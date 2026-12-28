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

FutureProvider<List<T>> _mine<T>(
  Future<List<T>> Function(Ref ref, String profileId) load,
) => FutureProvider<List<T>>((ref) async {
  final profile = await ref.watch(profileProvider.future);
  return profile == null ? const [] : load(ref, profile.id);
});

final vehiclesProvider = _mine(
  (ref, id) => ref.watch(customerRepositoryProvider).vehicles(id),
);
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

class FavoritesController extends AsyncNotifier<List<String>> {
  @override
  Future<List<String>> build() async {
    final profile = await ref.watch(profileProvider.future);
    return profile == null
        ? const []
        : ref.watch(customerRepositoryProvider).favorites(profile.id);
  }

  /// Shows at once and goes back if the server refuses.
  Future<void> toggle(String productId) async {
    final profile = await ref.read(profileProvider.future);
    if (profile == null) return;
    final before = await future;
    final saved = !before.contains(productId);
    state = AsyncData([
      if (saved) productId,
      ...before.where((id) => id != productId),
    ]);
    try {
      await ref
          .read(customerRepositoryProvider)
          .setFavorite(profile.id, productId, saved: saved);
    } on Object {
      state = AsyncData(before);
      rethrow;
    }
  }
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
  final profile = await ref.watch(profileProvider.future);
  return profile == null
      ? null
      : ref.watch(customerRepositoryProvider).loyalty(profile.id);
});

/// Finished work, of one car or of all when the id is null.
final serviceRecordsProvider = FutureProvider.autoDispose
    .family<List<ServiceRecord>, String?>((ref, vehicleId) async {
      final profile = await ref.watch(profileProvider.future);
      return profile == null
          ? const []
          : ref
                .watch(customerRepositoryProvider)
                .serviceRecords(profile.id, vehicleId: vehicleId);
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

/// What to load again when a table changes on the server.
final liveTables = <String, List<ProviderOrFamily>>{
  'bookings': [bookingsProvider, slotsProvider],
  'orders': [ordersProvider],
  'notifications': [notificationsProvider],
  'service_records': [serviceRecordsProvider],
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
