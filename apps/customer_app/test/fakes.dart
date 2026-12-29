import 'dart:async';

import 'package:core/core.dart';
import 'package:customer_app/install/install_service.dart';
import 'package:customer_app/push/push_service.dart';
import 'package:customer_app/sound/sounds.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart' show baghdadToday;

final ready = ConfigReady(
  AppConfig(
    environment: AppEnvironment.development,
    supabaseUrl: Uri.parse('http://localhost'),
    supabasePublishableKey: 'test',
    oneSignalAppId: 'app',
  ),
);

const oilChange = CarService(
  id: 'oil',
  categoryId: 'maintenance',
  nameAr: 'تبديل الدهن',
  nameEn: 'Oil change',
  descriptionAr: 'السعر بحسب نوع الدهن.\n- تبديل الدهن\n- تبديل الفلتر',
  price: 25000,
  durationMinutes: 30,
  countsForLoyalty: true,
);
const inspection = CarService(
  id: 'inspection',
  categoryId: 'maintenance',
  nameAr: 'فحص عام',
  nameEn: 'Inspection',
  price: 10000,
  priceIsStarting: true,
  durationMinutes: 60,
);
const filter = Product(
  id: 'filter',
  categoryId: 'filters',
  nameAr: 'فلتر هواء',
  nameEn: 'Air filter',
  price: 12000,
  oldPrice: 15000,
  isFeatured: true,
  isInStock: true,
  specs: [ProductSpec(labelAr: 'النوع', valueAr: 'ورقي')],
  fits: [VehicleFit(makeId: 'toyota', yearFrom: 2015, yearTo: 2020)],
);
const wiper = Product(
  id: 'wiper',
  categoryId: 'filters',
  nameAr: 'مساحة زجاج',
  price: 8000,
  fitsAllVehicles: true,
);
const toyota = VehicleMake(id: 'toyota', nameEn: 'Toyota', nameAr: 'تويوتا');
const corolla = VehicleModel(
  id: 'corolla',
  makeId: 'toyota',
  nameEn: 'Corolla',
  nameAr: 'كورولا',
);
const car = Vehicle(
  id: 'car',
  makeId: 'toyota',
  modelId: 'corolla',
  year: 2018,
  plateNumber: '12345 بغداد',
  make: toyota,
  model: corolla,
);
final profile = Profile(
  id: 'me',
  userId: 'user',
  fullName: 'علي حسن',
  phone: '+9647701234567',
  referralCode: 'ALI123',
  visits: 5,
  createdAt: DateTime.utc(2026),
);

/// The server's side of the tests: what it holds and what it was asked to do.
class FakeServer {
  bool wantsOffers = false;

  int serviceLoads = 0;
  List<CarService> services = [oilChange, inspection];
  String? userId;
  final users = StreamController<String?>.broadcast();
  List<Vehicle> vehicles = [car];
  List<Booking> bookings = [];
  List<Order> orders = [];
  List<Product> products = [filter, wiper];
  LoyaltyStatus loyalty = const LoyaltyStatus(punches: 4, target: 9);
  List<DateTime> slots = [];
  bool todayIsFull = false;
  List<DateTime> nextSlots = [];
  List<OilReminder> reminders = [];
  List<Review> reviews = [];
  List<String> favorites = [];
  List<String> likedServices = [];
  Invitation? invitation;
  List<Comment> comments = [
    Comment(
      id: 'first',
      authorName: 'سارة',
      body: 'خدمة سريعة',
      createdAt: DateTime.utc(2026, 3, 2),
    ),
    Comment(
      id: 'answer',
      parentId: 'first',
      byStaff: true,
      body: 'شكرًا لك',
      createdAt: DateTime.utc(2026, 3, 3),
    ),
  ];
  List<AppNotification> notifications = [
    AppNotification(
      id: 'n',
      type: NotificationType.order,
      titleAr: 'طلبك جاهز',
      titleEn: 'Your order is ready',
      bodyAr: 'يمكنك استلامه.',
      bodyEn: 'You can collect it.',
      entityId: 'order',
      createdAt: DateTime.utc(2026, 3, 1, 9),
    ),
  ];

  /// Tables changed by somebody else.
  // Lives as long as the test.
  // ignore: close_sinks
  final changes = StreamController<String?>.broadcast();

  /// Whether some reads find no server.
  bool isDown = false;

  /// How long the server takes to change a like.
  Duration delay = Duration.zero;

  /// Thrown by the next write.
  AppFailure? failure;
  final calls = <String, Map<String, Object?>>{};

  void write(String name, [Map<String, Object?> arguments = const {}]) {
    calls[name] = arguments;
    final failure = this.failure;
    this.failure = null;
    if (failure != null) throw failure;
  }

  void signIn(String? id) {
    userId = id;
    users.add(id);
  }
}

class FakeChanges implements ChangesRepository {
  FakeChanges(this.server);
  final FakeServer server;

  @override
  Stream<String?> watch(Iterable<String> tables) => server.changes.stream;
}

class FakeAuth extends Fake implements AuthRepository {
  FakeAuth(this.server);
  final FakeServer server;

  @override
  String? get userId => server.userId;

  @override
  Stream<String?> watchUserId() => server.users.stream;

  @override
  Future<void> signIn(String phone, String password, {String? captcha}) async {
    server
      ..write('signIn', {'phone': phone, 'password': password})
      ..signIn('user');
  }

  @override
  Future<void> signUp({
    required String name,
    required String phone,
    required String password,
    String? captcha,
  }) async {
    server
      ..write('signUp', {'name': name, 'phone': phone})
      ..signIn('user');
  }

  @override
  Future<void> signOut() async => server.signIn(null);

  @override
  Future<void> setAvatar(Photo? photo, {String? previous}) async =>
      server.write('avatar', {'photo': photo, 'previous': previous});

  @override
  Future<void> requestPasswordReset(String phone) async =>
      server.write('requestReset', {'phone': phone});

  @override
  Future<void> resetPassword({
    required String phone,
    required String code,
    required String password,
  }) async => server.write('reset', {'phone': phone, 'code': code});
}

class FakeCatalog extends Fake implements CatalogRepository {
  FakeCatalog(this.server);
  final FakeServer server;

  @override
  String imageUrl(String path) => 'http://localhost/$path';

  @override
  Future<List<ServiceCategory>> serviceCategories() async => const [
    ServiceCategory(id: 'maintenance', code: 'maintenance', nameAr: 'الصيانة'),
  ];

  @override
  Future<List<CarService>> services() async {
    server.serviceLoads++;
    return server.services;
  }

  @override
  Future<List<ProductCategory>> productCategories() async => const [
    ProductCategory(id: 'filters', nameAr: 'فلاتر', nameEn: 'Filters'),
  ];

  @override
  Future<List<Product>> products(ProductQuery query, {int page = 0}) async => [
    for (final product in server.products)
      if (product.nameAr.contains(query.text) &&
          (!query.featuredOnly || product.isFeatured))
        product,
  ];

  @override
  Future<List<Product>> productsById(
    List<String> ids, {
    String copy = 'ids',
  }) async => [
    for (final product in server.products)
      if (ids.contains(product.id)) product,
  ];

  @override
  Future<Product?> product(String id) async =>
      server.products.where((product) => product.id == id).firstOrNull;

  @override
  Future<List<Offer>> offers() async => [
    for (final (id, title, product, service) in const [
      ('a', 'خصم على فلتر الهواء لجميع السيارات', 'filter', null),
      ('b', 'عرض تبديل الدهن', null, 'oil'),
      ('c', 'أهلاً بكم في المركز', null, null),
    ])
      Offer(
        id: id,
        titleAr: title,
        imagePath: id,
        startsAt: DateTime(2020),
        productId: product,
        serviceId: service,
      ),
  ];

  @override
  String avatarUrl(String path) => 'http://localhost/$path';

  @override
  Future<List<CustomerLevel>> levels() async => const [
    CustomerLevel(id: LevelId.silver, minVisits: 3, perksAr: 'فحص مجاني'),
    CustomerLevel(id: LevelId.gold, minVisits: 8),
    CustomerLevel(id: LevelId.diamond, minVisits: 15),
  ];

  @override
  Future<List<VehicleMake>> vehicleMakes() async => const [toyota];

  @override
  Future<List<VehicleModel>> vehicleModels() async => const [corolla];

  @override
  Future<CentreInfo> centre() async => const CentreInfo(
    whatsappPhone: '+9647800000000',
    addressAr: 'بغداد',
    latitude: 33.3,
    longitude: 44.3,
    loyaltyRequiredCount: 9,
    deliveryRetentionDays: 7,
    referralAmount: 5000,
  );
}

class FakeCustomer extends Fake implements CustomerRepository {
  FakeCustomer(this.server);
  final FakeServer server;

  @override
  Future<Profile> profile() async =>
      _profile.copyWith(marketingOptIn: server.wantsOffers);

  @override
  Future<void> updateProfile({String? fullName, bool? marketingOptIn}) async {
    server
      ..write('updateProfile', {'offers': marketingOptIn})
      ..wantsOffers = marketingOptIn ?? server.wantsOffers;
  }

  @override
  Future<List<Vehicle>> vehicles(String profileId) async => server.vehicles;

  @override
  Future<void> addVehicle(VehicleDraft draft) async {
    server.write('addVehicle', draft.toJson());
    server.vehicles = [
      ...server.vehicles,
      Vehicle(
        id: 'new',
        makeId: draft.makeId,
        modelId: draft.modelId,
        otherMake: draft.otherMake,
        otherModel: draft.otherModel,
        year: draft.year,
        plateNumber: draft.plateNumber,
      ),
    ];
  }

  @override
  Future<void> deleteVehicle(String id) async =>
      server.write('deleteVehicle', {'id': id});

  @override
  Future<List<ServiceRecord>> serviceRecords(
    String profileId, {
    String? vehicleId,
  }) async => [
    ServiceRecord(
      id: 'record',
      nameAr: 'تبديل الدهن',
      amountPaid: 25000,
      performedAt: DateTime.utc(2026, 3, 1, 9),
    ),
  ];

  @override
  Future<List<OilReminder>> oilReminders(String profileId) async =>
      server.reminders;

  @override
  Future<void> setOilReminder(
    String id, {
    required DateTime dueOn,
    required bool isEnabled,
  }) async => server.write('setOilReminder', {
    'id': id,
    'dueOn': dueOn,
    'isEnabled': isEnabled,
  });

  @override
  Future<List<Review>> reviews(String profileId) async => server.reviews;

  @override
  Future<void> submitReview({
    required int rating,
    String? comment,
    String? bookingId,
    String? orderId,
  }) async {
    server
      ..write('review', {'rating': rating, 'bookingId': bookingId})
      ..reviews = [
        Review(
          id: 'review',
          rating: rating,
          comment: comment,
          bookingId: bookingId,
          orderId: orderId,
          createdAt: DateTime.utc(2026),
        ),
      ];
  }

  @override
  Future<List<String>> favorites(String profileId) async => server.favorites;

  @override
  Future<void> setFavorite(
    String profileId,
    String productId, {
    required bool saved,
  }) async {
    if (server.delay > Duration.zero) await Future<void>.delayed(server.delay);
    server
      ..write('favorite', {'productId': productId, 'saved': saved})
      ..favorites = [if (saved) productId];
  }

  @override
  Future<List<String>> likedServices(String profileId) async =>
      server.likedServices;

  @override
  Future<void> setServiceLike(
    String profileId,
    String serviceId, {
    required bool liked,
  }) async {
    server
      ..write('likeService', {'serviceId': serviceId, 'liked': liked})
      ..likedServices = [if (liked) serviceId];
  }

  @override
  Future<List<PersonalCoupon>> coupons() async => const [
    PersonalCoupon(code: 'FRIEND1', amount: 5000),
  ];

  @override
  Future<String?> useReferralCode(String code) async {
    server.write('referral', {'code': code});
    return null;
  }

  @override
  Future<Invitation?> invitation(String code) async => server.invitation;

  @override
  Future<void> markNotificationsRead(String profileId) async {
    server.write('markRead');
    server.notifications = [
      for (final item in server.notifications)
        item.copyWith(readAt: DateTime.utc(2026, 4)),
    ];
  }

  @override
  Future<LoyaltyStatus> loyalty(String profileId) async => server.loyalty;

  @override
  Future<String?> redeemInvitation(String code) async {
    server.write('redeem', {'code': code});
    return code == 'GOOD' ? null : 'invalid_code';
  }

  @override
  Future<List<AppNotification>> notifications(String profileId) async =>
      server.notifications;
}

final _profile = profile;

class FakeBookings extends Fake implements BookingRepository {
  FakeBookings(this.server);
  final FakeServer server;

  @override
  Future<BookingSettings> settings() async => server.isDown
      ? throw const NetworkFailure()
      : const BookingSettings(
          capacity: 2,
          maxActivePerCustomer: 3,
          slotIntervalMinutes: 30,
          minNoticeMinutes: 60,
          maxDaysAhead: 14,
          cancelCutoffMinutes: 120,
        );

  @override
  Future<List<BusinessHours>> businessHours() async => [
    for (var day = 0; day < 7; day++)
      BusinessHours(
        id: '$day',
        weekday: day,
        opensAt: '08:00:00',
        closesAt: '18:00:00',
      ),
  ];

  @override
  Future<List<DateTime>> availableSlots(
    DateTime day,
    List<String> serviceIds,
  ) async => server.slots;

  @override
  Future<List<DateTime>> nextSlots(
    List<String> serviceIds, {
    int limit = 3,
  }) async => server.nextSlots;

  @override
  Future<List<DateTime>> rescheduleSlots(String id, DateTime day) async =>
      server.todayIsFull && day.day == baghdadToday().day ? [] : server.slots;

  @override
  Future<void> reschedule(String id, DateTime startsAt) async {
    server
      ..write('reschedule', {'id': id, 'startsAt': startsAt})
      ..bookings = [booking(startsAt: startsAt)];
  }

  @override
  Future<void> answerExtra(String id, {required bool accept}) async =>
      server.write('answerExtra', {'id': id, 'accept': accept});

  @override
  Future<String> create({
    required String requestId,
    required String vehicleId,
    required List<String> serviceIds,
    required DateTime startsAt,
    required bool useReward,
    String? note,
  }) async {
    server.write('book', {
      'requestId': requestId,
      'vehicleId': vehicleId,
      'serviceIds': serviceIds,
      'startsAt': startsAt,
      'useReward': useReward,
    });
    server.bookings = [booking(startsAt: startsAt)];
    return 'booking';
  }

  @override
  Future<List<Booking>> mine(String profileId) async => server.bookings;

  @override
  Future<void> cancel(String id) async => server.write('cancelBooking');
}

class FakeOrders extends Fake implements OrderRepository {
  FakeOrders(this.server);
  final FakeServer server;

  @override
  Future<List<Governorate>> governorates() async {
    if (server.isDown) throw const NetworkFailure();
    return const [
      Governorate(id: 'baghdad', nameAr: 'بغداد', nameEn: 'Baghdad'),
    ];
  }

  @override
  Future<bool> deliveryEnabled() async => true;

  @override
  Future<Quote> quote(
    List<CartLine> lines,
    FulfillmentMethod method, {
    String? governorateId,
    String? coupon,
  }) async {
    if (coupon != null && coupon != 'OIL10') {
      throw const RejectedFailure('coupon_invalid');
    }
    final discount = coupon == null ? 0 : 1000;
    final subtotal = lines.fold(
      0,
      (sum, line) =>
          sum +
          line.quantity *
              server.products.firstWhere((p) => p.id == line.productId).price,
    );
    final fee = method == FulfillmentMethod.delivery ? 5000 : 0;
    return Quote(
      subtotal: subtotal,
      deliveryFee: fee,
      discount: discount,
      total: subtotal + fee - discount,
    );
  }

  @override
  Future<String> create({
    required String requestId,
    required List<CartLine> lines,
    required FulfillmentMethod method,
    required int expectedTotal,
    DeliveryAddress? address,
    String? note,
    String? coupon,
  }) async {
    server.write('order', {
      'coupon': coupon,
      'requestId': requestId,
      'lines': lines,
      'method': method,
      'expectedTotal': expectedTotal,
      'address': address,
    });
    server.orders = [order];
    return 'order';
  }

  @override
  Future<List<Order>> mine(String profileId) async => server.orders;

  @override
  Future<void> cancel(String id) async => server.write('cancelOrder');
}

class FakeComments extends Fake implements CommentRepository {
  FakeComments(this.server);
  final FakeServer server;

  @override
  Future<List<Comment>> page(CommentTarget target, {DateTime? before}) async =>
      server.comments;

  @override
  Future<void> add(
    CommentTarget target,
    String body, {
    String? parentId,
  }) async {
    server
      ..write('comment', {
        'productId': target.productId,
        'body': body,
        'parentId': parentId,
      })
      ..comments = [
        Comment(
          id: 'mine',
          parentId: parentId,
          authorName: 'علي حسن',
          isMine: true,
          body: body,
          createdAt: DateTime.utc(2026, 5),
        ),
        ...server.comments,
      ];
  }

  @override
  Future<void> delete(String id) async {
    server
      ..write('deleteComment', {'id': id})
      ..comments = [...server.comments.where((c) => c.id != id)];
  }
}

class FakeDevice extends Fake implements DeviceServices {
  final opened = <Uri>[];
  GeoPoint? location;
  Photo? photo;

  @override
  Future<Photo?> pickPhoto({double maxSide = 1600}) async => photo;

  @override
  Future<bool> open(Uri uri) async {
    opened.add(uri);
    return true;
  }

  @override
  Future<GeoPoint?> currentLocation() async => location;
}

Booking booking({
  required DateTime startsAt,
  BookingStatus status = BookingStatus.pending,
}) => Booking(
  id: 'booking',
  bookingNumber: 1001,
  startsAt: startsAt,
  endsAt: startsAt.add(const Duration(minutes: 30)),
  status: status,
  vehicle: car,
  services: const [
    BookedService(
      id: 'line',
      serviceId: 'oil',
      nameAr: 'تبديل الدهن',
      price: 25000,
      durationMinutes: 30,
      countsForLoyalty: true,
    ),
  ],
  history: [BookingEvent(status: status, createdAt: DateTime.utc(2026, 3))],
);

final order = Order(
  id: 'order',
  orderNumber: 5001,
  profileId: 'me',
  fulfillment: FulfillmentMethod.pickup,
  status: OrderStatus.pendingConfirmation,
  subtotal: 24000,
  deliveryFee: 0,
  total: 24000,
  createdAt: DateTime.utc(2026, 3),
  items: const [
    OrderItem(
      id: 'item',
      productId: 'filter',
      nameAr: 'فلتر هواء',
      unitPrice: 12000,
      quantity: 2,
      lineTotal: 24000,
    ),
  ],
  history: [
    OrderEvent(
      status: OrderStatus.pendingConfirmation,
      createdAt: DateTime.utc(2026, 3),
    ),
  ],
);

class FakePush implements PushService {
  PushStatus now = PushStatus.off;
  final accounts = <String?>[];
  String? language;
  late PushTapped tap;

  @override
  Future<void> start(String appId, {required PushTapped onTapped}) async =>
      tap = onTapped;
  @override
  Future<void> identify(String? userId) async => accounts.add(userId);
  @override
  Future<void> setLanguage(String code) async => language = code;
  bool allowed = false;
  @override
  bool get isAllowed => allowed;
  @override
  bool needsTap = true;
  @override
  Future<PushStatus> status() async => now;
  @override
  Future<void> enable() async => now = PushStatus.on;
}

class FakeInstall implements InstallService {
  FakeInstall([this.way = InstallWay.none]);
  @override
  InstallWay way;
  int asked = 0;

  @override
  Future<bool> install() async {
    asked++;
    way = InstallWay.none;
    return true;
  }
}

OilReminder reminder({required int dueIn}) {
  final today = baghdadToday();
  return OilReminder(
    id: 'reminder',
    vehicleId: 'car',
    changedOn: DateTime(today.year, today.month, today.day + dueIn - 90),
    dueOn: DateTime(today.year, today.month, today.day + dueIn),
    isEnabled: true,
    vehicle: car,
  );
}

class FakeSounds implements SoundPlayer {
  final played = <AppSound>[];

  @override
  Future<void> play(AppSound sound) async => played.add(sound);
}
