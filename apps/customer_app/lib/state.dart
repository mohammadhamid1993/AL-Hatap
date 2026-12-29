import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

final customerRepositoryProvider = Provider<CustomerRepository>(
  (ref) => CustomerRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(offlineCacheProvider),
  ),
);

final cartRepositoryProvider = Provider<CartRepository>(
  (ref) => CartRepository(ref.watch(keyValueStoreProvider)),
);

/// Everything below is null or empty for guests, and reloads when the account
/// changes.
final profileProvider = FutureProvider<Profile?>((ref) async {
  if (ref.watch(userIdProvider) == null) return null;
  return ref.watch(customerRepositoryProvider).profile();
});

/// Only whose profile it is, so that a new name or picture loads nothing else
/// again.
Future<String?> _myId(Ref ref) =>
    ref.watch(profileProvider.selectAsync((profile) => profile?.id));

FutureProvider<List<T>> _mine<T>(
  Future<List<T>> Function(Ref ref, String profileId) load,
) => FutureProvider<List<T>>((ref) async {
  final id = await _myId(ref);
  return id == null ? const [] : load(ref, id);
});

final vehiclesProvider = _mine(
  (ref, id) => ref.watch(customerRepositoryProvider).vehicles(id),
);

/// The car someone picked to look at, kept on this device.
final chosenCarProvider = NotifierProvider<ChosenCarController, String?>(
  ChosenCarController.new,
);

class ChosenCarController extends Notifier<String?> {
  static const _key = 'home.car';

  @override
  String? build() {
    // One just added is the one they want to see.
    ref.listen(vehiclesProvider, (before, now) {
      final known = before?.value?.map((car) => car.id).toSet();
      final added = [
        if (known != null)
          for (final car in now.value ?? const <Vehicle>[])
            if (!known.contains(car.id)) car.id,
      ];
      if (added.length == 1) choose(added.single);
    });
    return ref.watch(keyValueStoreProvider).getString(_key);
  }

  void choose(String id) {
    if (id == state) return;
    state = id;
    // Lasts until the app is closed when it cannot be saved.
    ref.read(keyValueStoreProvider).setString(_key, id).ignore();
  }
}

/// The car the app is about: the one picked, or else the one that came to the
/// centre last. Null without cars, and until that is known.
final shownCarProvider = Provider<Vehicle?>((ref) {
  final cars = ref.watch(vehiclesProvider).value ?? const [];
  Vehicle? find(String? id) => cars.where((car) => car.id == id).firstOrNull;
  // Watched even with one car, to notice the second.
  final chosen = find(ref.watch(chosenCarProvider));
  if (cars.length < 2) return cars.firstOrNull;
  if (chosen != null) return chosen;
  final bookings = ref.watch(bookingsProvider);
  if (bookings.isLoading && !bookings.hasValue) return null;
  return bookings.value
          ?.map((booking) => find(booking.vehicle?.id))
          .nonNulls
          .firstOrNull ??
      cars.first;
});

final bookingsProvider = _mine(
  (ref, id) => ref.watch(bookingRepositoryProvider).mine(id),
);
final ordersProvider = _mine(
  (ref, id) => ref.watch(orderRepositoryProvider).mine(id),
);
final notificationsProvider = _mine(
  (ref, id) => ref.watch(customerRepositoryProvider).notifications(id),
);

final oilRemindersProvider = _mine(
  (ref, id) => ref.watch(customerRepositoryProvider).oilReminders(id),
);
final reviewsProvider = _mine(
  (ref, id) => ref.watch(customerRepositoryProvider).reviews(id),
);

/// Ids of saved products, newest first.
final favoritesProvider =
    AsyncNotifierProvider<FavoritesController, List<String>>(
      FavoritesController.new,
    );

class FavoritesController extends _LikesController {
  @override
  Future<List<String>> load(String profileId) =>
      ref.watch(customerRepositoryProvider).favorites(profileId);

  @override
  Future<void> save(String profileId, String id, {required bool liked}) => ref
      .read(customerRepositoryProvider)
      .setFavorite(profileId, id, saved: liked);
}

abstract class _LikesController extends AsyncNotifier<List<String>> {
  Future<List<String>> load(String profileId);

  Future<void> save(String profileId, String id, {required bool liked});

  @override
  Future<List<String>> build() async {
    final id = await _myId(ref);
    return id == null ? const [] : load(id);
  }

  /// Shows at once and goes back if the server refuses.
  Future<void> toggle(String id) async {
    final profile = await ref.read(profileProvider.future);
    if (profile == null) return;
    final before = await future;
    final liked = !before.contains(id);
    state = AsyncData([if (liked) id, ...before.where((other) => other != id)]);
    try {
      await save(profile.id, id, liked: liked);
    } on Object {
      state = AsyncData(before);
      rethrow;
    }
  }
}

/// Ids of the liked services.
final likedServicesProvider =
    AsyncNotifierProvider<LikedServicesController, List<String>>(
      LikedServicesController.new,
    );

class LikedServicesController extends _LikesController {
  @override
  Future<List<String>> load(String profileId) =>
      ref.watch(customerRepositoryProvider).likedServices(profileId);

  @override
  Future<void> save(String profileId, String id, {required bool liked}) => ref
      .read(customerRepositoryProvider)
      .setServiceLike(profileId, id, liked: liked);
}

final favoriteProductsProvider = FutureProvider<List<Product>>((ref) async {
  final ids = await ref.watch(favoritesProvider.future);
  final products = await ref
      .watch(catalogRepositoryProvider)
      .productsById(ids, copy: 'favorites');
  return [
    for (final id in ids) ...products.where((product) => product.id == id),
  ];
});

final loyaltyProvider = FutureProvider<LoyaltyStatus?>((ref) async {
  final id = await _myId(ref);
  return id == null ? null : ref.watch(customerRepositoryProvider).loyalty(id);
});

/// Finished work, of one car or of all when the id is null.
final serviceRecordsProvider = FutureProvider.autoDispose
    .family<List<ServiceRecord>, String?>((ref, vehicleId) async {
      final id = await _myId(ref);
      return id == null
          ? const []
          : ref
                .watch(customerRepositoryProvider)
                .serviceRecords(id, vehicleId: vehicleId);
    });

final vehiclePhotoProvider = FutureProvider.autoDispose.family<String, String>(
  (ref, path) => ref.watch(authRepositoryProvider).vehiclePhotoUrl(path),
);

final offersProvider = FutureProvider<List<Offer>>(
  (ref) => ref.watch(catalogRepositoryProvider).offers(),
);

final featuredProvider = FutureProvider<List<Product>>(
  (ref) => ref
      .watch(catalogRepositoryProvider)
      .products(const ProductQuery(featuredOnly: true)),
);

final productProvider = FutureProvider.autoDispose.family<Product?, String>(
  (ref, id) => ref.watch(catalogRepositoryProvider).product(id),
);

class ProductPage {
  const ProductPage(this.items, {required this.hasMore});

  final List<Product> items;
  final bool hasMore;
}

final productListProvider = AsyncNotifierProvider.autoDispose
    .family<ProductListController, ProductPage, ProductQuery>(
      ProductListController.new,
    );

class ProductListController extends AsyncNotifier<ProductPage> {
  ProductListController(this.query);

  final ProductQuery query;
  int _page = 0;

  /// Loading again brings back as many pages as were open.
  @override
  Future<ProductPage> build() async {
    var loaded = const ProductPage([], hasMore: true);
    final last = _page;
    for (_page = 0; ; _page++) {
      loaded = await _load(loaded.items);
      if (_page == last || !loaded.hasMore) return loaded;
    }
  }

  Future<ProductPage> _load(List<Product> before) async {
    final next = await ref
        .read(catalogRepositoryProvider)
        .products(query, page: _page);
    final known = {for (final product in before) product.id};
    return ProductPage([
      ...before,
      // A product added meanwhile shifts the pages by one.
      ...next.where((product) => !known.contains(product.id)),
    ], hasMore: next.length == CatalogRepository.pageSize);
  }

  Future<void> loadMore() async {
    final current = state.requireValue;
    _page++;
    try {
      state = AsyncData(await _load(current.items));
    } on Object {
      _page--;
      rethrow;
    }
  }
}

final governoratesProvider = FutureProvider<List<Governorate>>(
  (ref) => ref.watch(orderRepositoryProvider).governorates(),
);
final deliveryEnabledProvider = FutureProvider<bool>(
  (ref) => ref.watch(orderRepositoryProvider).deliveryEnabled(),
);
final bookingSettingsProvider = FutureProvider<BookingSettings>(
  (ref) => ref.watch(bookingRepositoryProvider).settings(),
);
final businessHoursProvider = FutureProvider<List<BusinessHours>>(
  (ref) => ref.watch(bookingRepositoryProvider).businessHours(),
);

/// Free times for a day and a comma-separated list of service ids.
final slotsProvider = FutureProvider.autoDispose
    .family<List<DateTime>, ({DateTime day, String services})>(
      (ref, key) => ref
          .watch(bookingRepositoryProvider)
          .availableSlots(key.day, key.services.split(',')),
    );

/// The nearest free times for a comma-separated list of service ids.
final nextSlotsProvider = FutureProvider.autoDispose
    .family<List<DateTime>, String>(
      (ref, services) => ref
          .watch(bookingRepositoryProvider)
          .nextSlots(services.split(','), limit: 6),
    );

/// Free times to move a booking to.
final rescheduleSlotsProvider = FutureProvider.autoDispose
    .family<List<DateTime>, ({String id, DateTime day})>(
      (ref, key) =>
          ref.watch(bookingRepositoryProvider).rescheduleSlots(key.id, key.day),
    );

final couponsProvider = FutureProvider<List<PersonalCoupon>>((ref) async {
  final id = await _myId(ref);
  return id == null
      ? const []
      : ref.watch(customerRepositoryProvider).coupons();
});

/// Who a link from the centre is for.
final invitationProvider = FutureProvider.autoDispose
    .family<Invitation?, String>(
      (ref, code) => ref.watch(customerRepositoryProvider).invitation(code),
    );

class CommentPage {
  const CommentPage(this.items, {required this.hasMore});

  final List<Comment> items;
  final bool hasMore;

  /// Those that answer no other, newest first.
  Iterable<Comment> get threads => items.where((c) => c.parentId == null);

  Iterable<Comment> repliesTo(String id) =>
      items.where((c) => c.parentId == id);
}

final commentsProvider = AsyncNotifierProvider.autoDispose
    .family<CommentsController, CommentPage, CommentTarget>(
      CommentsController.new,
    );

class CommentsController extends AsyncNotifier<CommentPage> {
  CommentsController(this.target);

  final CommentTarget target;
  int _pages = 1;

  /// Loading again brings back as many pages as were open.
  @override
  Future<CommentPage> build() async {
    ref.watch(userIdProvider);
    var loaded = const CommentPage([], hasMore: true);
    for (var i = 0; i < _pages && loaded.hasMore; i++) {
      loaded = await _load(loaded);
    }
    return loaded;
  }

  Future<CommentPage> _load(CommentPage before) async {
    final next = await ref
        .read(commentRepositoryProvider)
        .page(target, before: before.threads.lastOrNull?.createdAt);
    final threads = next.where((c) => c.parentId == null).length;
    return CommentPage([
      ...before.items,
      ...next,
    ], hasMore: threads == CommentRepository.pageSize);
  }

  Future<void> loadMore() async {
    state = AsyncData(await _load(state.requireValue));
    _pages++;
  }
}

final cartProvider = NotifierProvider<CartController, List<CartLine>>(
  CartController.new,
);

class CartController extends Notifier<List<CartLine>> {
  static const maxQuantity = 99;

  @override
  List<CartLine> build() => ref.watch(cartRepositoryProvider).load();

  void add(String productId, int quantity) {
    final present = state.any((line) => line.productId == productId);
    _set([
      for (final line in state)
        line.productId == productId
            ? line.copyWith(
                quantity: (line.quantity + quantity).clamp(1, maxQuantity),
              )
            : line,
      if (!present) CartLine(productId: productId, quantity: quantity),
    ]);
  }

  void setQuantity(String productId, int quantity) => _set([
    for (final line in state)
      line.productId == productId ? line.copyWith(quantity: quantity) : line,
  ]);

  void remove(String productId) =>
      _set(state.where((line) => line.productId != productId).toList());

  void clear() => _set(const []);

  void _set(List<CartLine> lines) {
    state = lines;
    unawaited(ref.read(cartRepositoryProvider).save(lines));
  }
}

/// Products in the cart, by id. One that is no longer sold is missing.
final cartProductsProvider = FutureProvider<Map<String, Product>>((ref) async {
  // Only the products matter here, so changing a quantity loads nothing.
  final ids = ref.watch(
    cartProvider.select(
      (lines) => lines.map((line) => line.productId).join(','),
    ),
  );
  final products = await ref
      .watch(catalogRepositoryProvider)
      .productsById(ids.isEmpty ? const [] : ids.split(','));
  return {for (final product in products) product.id: product};
});

typedef QuoteKey = ({
  FulfillmentMethod method,
  String? governorateId,
  String? coupon,
});

final quoteProvider = FutureProvider.autoDispose.family<Quote, QuoteKey>((
  ref,
  key,
) async {
  final lines = ref.watch(cartProvider);
  // Emptied by the order just sent.
  if (lines.isEmpty) {
    return const Quote(subtotal: 0, deliveryFee: 0, total: 0);
  }
  return ref
      .watch(orderRepositoryProvider)
      .quote(
        lines,
        key.method,
        governorateId: key.governorateId,
        coupon: key.coupon,
      );
});

/// What an invitation adds from earlier visits to the centre.
final linkedHistory = <ProviderOrFamily>[
  profileProvider,
  loyaltyProvider,
  vehiclesProvider,
  serviceRecordsProvider,
  bookingsProvider,
  oilRemindersProvider,
  couponsProvider,
];

/// What to load again when a table changes on the server.
final liveTables = <String, List<ProviderOrFamily>>{
  'bookings': [
    bookingsProvider,
    slotsProvider,
    nextSlotsProvider,
    rescheduleSlotsProvider,
  ],
  'booking_extras': [bookingsProvider],
  'comments': [commentsProvider],
  'orders': [ordersProvider],
  'notifications': [notificationsProvider],
  // The profile counts the visits, which decide the level.
  'service_records': [serviceRecordsProvider, profileProvider],
  'loyalty_accounts': [loyaltyProvider],
  'loyalty_rewards': [loyaltyProvider],
  'oil_reminders': [oilRemindersProvider],
  'reviews': [reviewsProvider],
  'products': [
    featuredProvider,
    productProvider,
    productListProvider,
    cartProductsProvider,
    favoriteProductsProvider,
    quoteProvider,
  ],
  'services': [servicesProvider],
  'banners': [offersProvider],
};
