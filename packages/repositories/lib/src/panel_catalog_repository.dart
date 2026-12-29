import 'dart:convert';

import 'package:core/core.dart';
import 'package:models/models.dart';
import 'package:services/services.dart' show KeyValueStore, Photo;
import 'package:supabase/supabase.dart';

import 'remote.dart';

/// Services, products, stock and offers as the panel manages them.
class PanelCatalogRepository {
  const PanelCatalogRepository(this._client, this._cache, this._store);

  static const _productColumns =
      '*, product_images(*), product_vehicle_compatibility(*)';

  /// Outside the cache, so signing out does not lose work.
  static const _outbox = 'outbox.stock';

  final SupabaseClient _client;
  final OfflineCache _cache;
  final KeyValueStore _store;

  // Categories ----------------------------------------------------------------

  Future<List<ServiceCategory>> serviceCategories() async => [
    for (final row in await _cache.read(
      'panel.service_categories',
      () => _client
          .from('service_categories')
          .select()
          .order('sort_order', ascending: true),
      personal: true,
    ))
      ServiceCategory.fromJson(row),
  ];

  Future<List<ProductCategory>> productCategories() async => [
    for (final row in await _cache.read(
      'panel.product_categories',
      () => _client
          .from('product_categories')
          .select()
          .order('sort_order', ascending: true),
      personal: true,
    ))
      ProductCategory.fromJson(row),
  ];

  /// Service categories are fixed: the apps know them by code.
  Future<void> updateServiceCategory(
    String id, {
    required String nameAr,
    required String? nameEn,
    required bool isActive,
  }) => guard(
    () => _client
        .from('service_categories')
        .update({'name_ar': nameAr, 'name_en': nameEn, 'is_active': isActive})
        .eq('id', id),
  );

  Future<void> saveProductCategory({
    String? id,
    required String nameAr,
    required String? nameEn,
    required bool isActive,
  }) => guard(() async {
    final values = {
      'name_ar': nameAr,
      'name_en': nameEn,
      'is_active': isActive,
    };
    final table = _client.from('product_categories');
    id == null
        ? await table.insert(values)
        : await table.update(values).eq('id', id);
  });

  Future<void> deleteProductCategory(String id) =>
      guard(() => _client.from('product_categories').delete().eq('id', id));

  // Services ------------------------------------------------------------------

  Future<List<CarService>> services() async => [
    for (final row in await _cache.read(
      'panel.services',
      () => _client
          .from('services')
          .select('*, service_images(*)')
          .order('sort_order', ascending: true)
          .order('name_ar', ascending: true)
          .order(
            'sort_order',
            ascending: true,
            referencedTable: 'service_images',
          ),
      personal: true,
    ))
      CarService.fromJson(row),
  ];

  /// Returns the id. Pictures are saved apart, by [saveImages].
  Future<String> saveService(CarService service, {required bool isNew}) =>
      _save('services', service.toJson()..remove('service_images'), isNew);

  /// Fails with `in_use` once it was booked; it can still be hidden.
  Future<void> deleteService(CarService service) => guard(() async {
    await _client.from('services').delete().eq('id', service.id);
    await _removeFiles([for (final image in service.images) image.storagePath]);
  });

  // Products ------------------------------------------------------------------

  static const pageSize = 30;

  Future<List<Product>> products({
    String text = '',
    String? categoryId,
    int page = 0,
  }) async {
    Future<List<Json>> fetch() => _client
        .rpc<List<dynamic>>(
          'search_products',
          params: {'p_query': text.trim(), 'p_category_id': categoryId},
        )
        .select(_productColumns)
        .order('created_at')
        .order('id')
        .order('sort_order', ascending: true, referencedTable: 'product_images')
        .range(page * pageSize, (page + 1) * pageSize - 1);
    final rows = text.trim().isEmpty
        ? await _cache.read(
            'panel.products.$categoryId.$page',
            fetch,
            personal: true,
          )
        : await guard(fetch);
    return rows.map(Product.fromJson).toList();
  }

  Future<Product?> product(String id) => guard(() async {
    final row = await _client
        .from('products')
        .select(_productColumns)
        .eq('id', id)
        .order('sort_order', ascending: true, referencedTable: 'product_images')
        .maybeSingle();
    return row == null ? null : Product.fromJson(row);
  });

  Future<String> saveProduct(Product product, {required bool isNew}) async {
    final id = await _save(
      'products',
      product.toJson()
        ..remove('product_images')
        ..remove('product_vehicle_compatibility')
        // Kept by the server from the stock.
        ..remove('is_in_stock'),
      isNew,
    );
    await guard(() async {
      final table = _client.from('product_vehicle_compatibility');
      final saved = isNew
          ? const <Json>[]
          : await table.select().eq('product_id', id);
      final wanted = product.fitsAllVehicles
          ? const <VehicleFit>[]
          : product.fits;
      final kept = <VehicleFit>[];
      for (final row in saved) {
        final fit = VehicleFit.fromJson(row);
        if (wanted.contains(fit) && !kept.contains(fit)) {
          kept.add(fit);
        } else {
          await table.delete().eq('id', row['id'] as Object);
        }
      }
      final added = wanted.toSet().difference(kept.toSet());
      if (added.isNotEmpty) {
        await table.insert([
          for (final fit in added) {'product_id': id, ...fit.toJson()},
        ]);
      }
    });
    return id;
  }

  /// Fails with `in_use` once it was ordered; it can still be hidden.
  Future<void> deleteProduct(Product product) => guard(() async {
    await _client.from('products').delete().eq('id', product.id);
    await _removeFiles([for (final image in product.images) image.storagePath]);
  });

  // The id is chosen here, so a retry after a lost answer cannot add it twice.
  Future<String> _save(String table, Json values, bool isNew) => guard(
    () async {
      final id = values['id'] as String;
      if (isNew) {
        await _client.from(table).upsert(values, ignoreDuplicates: true);
      }
      await _client.from(table).update({...values}..remove('id')).eq('id', id);
      return id;
    },
  );

  // Pictures ------------------------------------------------------------------

  /// Makes [pictures] the ones of a service or product, in this order. Each is
  /// a [CatalogImage] to keep or a [Photo] to upload. Starts from what the
  /// server has, so trying again after half of it leaves nothing twice.
  Future<void> saveImages({
    required bool ofProduct,
    required String ownerId,
    required List<Object> pictures,
  }) => guard(() async {
    final (table, column) = ofProduct
        ? ('product_images', 'product_id')
        : ('service_images', 'service_id');
    final kept = {
      for (final picture in pictures)
        if (picture is CatalogImage) picture.id,
    };
    final rows = await _client.from(table).select().eq(column, ownerId);
    final removed = [
      for (final row in rows)
        if (!kept.contains(row['id'])) row,
    ];
    for (final (index, picture) in pictures.indexed) {
      if (picture is Photo) {
        final path = await upload(picture);
        await _client.from(table).insert({
          column: ownerId,
          'storage_path': path,
          'sort_order': index,
        });
      } else if (picture is CatalogImage && picture.sortOrder != index) {
        await _client
            .from(table)
            .update({'sort_order': index})
            .eq('id', picture.id);
      }
    }
    if (removed.isEmpty) return;
    await _client.from(table).delete().inFilter('id', [
      for (final row in removed) row['id'] as Object,
    ]);
    await _removeFiles([
      for (final row in removed) row['storage_path'] as String,
    ]);
  });

  Future<String> upload(Photo photo) => guard(() async {
    final path = newId();
    await _client.storage
        .from('catalog')
        .uploadBinary(
          path,
          photo.bytes,
          fileOptions: FileOptions(
            contentType: photo.mimeType,
            // Names are never used again.
            cacheControl: '31536000',
          ),
        );
    return path;
  });

  Future<void> _removeFiles(List<String> paths) async {
    if (paths.isEmpty) return;
    await cleanUp(() => _client.storage.from('catalog').remove(paths));
  }

  // Offers --------------------------------------------------------------------

  Future<List<Offer>> offers() async => [
    for (final row in await _cache.read(
      'panel.offers',
      () => _client
          .from('banners')
          .select()
          .order('sort_order', ascending: true)
          .order('starts_at'),
      personal: true,
    ))
      Offer.fromJson(row),
  ];

  Future<void> saveOffer(Offer offer, {required bool isNew, Photo? picture}) =>
      guard(() async {
        final path = picture == null ? offer.imagePath : await upload(picture);
        await _save('banners', offer.copyWith(imagePath: path).toJson(), isNew);
        if (picture != null && offer.imagePath.isNotEmpty) {
          await _removeFiles([offer.imagePath]);
        }
      });

  Future<void> deleteOffer(Offer offer) => guard(() async {
    await _client.from('banners').delete().eq('id', offer.id);
    await _removeFiles([offer.imagePath]);
  });

  // Coupons -------------------------------------------------------------------

  /// Newest first, each with how many orders use it. Cancelled and declined
  /// orders give their use back.
  Future<List<Coupon>> coupons() async => [
    for (final row in await _cache.read(
      'panel.coupons',
      () => _client
          .from('coupons')
          .select('*, orders(count)')
          .not('orders.status', 'in', '(cancelled,rejected)')
          .order('created_at'),
      personal: true,
    ))
      Coupon.fromJson({
        ...row,
        'uses': ((row['orders'] as List).firstOrNull as Json?)?['count'] ?? 0,
      }),
  ];

  Future<void> saveCoupon(Coupon coupon, {required bool isNew}) =>
      guard(() => _save('coupons', coupon.toJson(), isNew));

  Future<void> deleteCoupon(String id) =>
      guard(() => _client.from('coupons').delete().eq('id', id));

  // Stock ---------------------------------------------------------------------

  Future<List<InventoryItem>> inventory() async => [
    for (final row in await _cache.read(
      'panel.inventory',
      () => _client
          .from('inventory')
          .select('*, products(*, product_images(*))')
          .order('quantity', ascending: true)
          .limit(1000),
      personal: true,
    ))
      InventoryItem.fromJson(row),
  ];

  Future<List<InventoryMovement>> movements(String productId) =>
      guard(() async {
        final rows = await _client
            .from('inventory_movements')
            .select()
            .eq('product_id', productId)
            .order('id')
            .limit(100);
        return rows.map(InventoryMovement.fromJson).toList();
      });

  Future<void> setLowStockThreshold(String productId, int threshold) => guard(
    () => _client
        .from('inventory')
        .update({'low_stock_threshold': threshold})
        .eq('product_id', productId),
  );

  /// Applies [change] now, or keeps it for [sendPending] when the server is out
  /// of reach. Returns whether it was applied.
  Future<bool> changeStock(PendingStockChange change) async {
    // Kept first: the answer can be lost after the server applied it.
    await _savePending([...pending(), change]);
    try {
      await _send(change);
    } on NetworkFailure {
      return false;
    } on Object {
      await _drop(change);
      rethrow;
    }
    await _drop(change);
    return true;
  }

  List<PendingStockChange> pending() {
    final saved = _store.getString(_outbox);
    if (saved == null) return const [];
    return [
      for (final json in jsonDecode(saved) as List)
        PendingStockChange.fromJson(json as Json),
    ];
  }

  /// Sends what is waiting, oldest first. A change the server refuses, such as
  /// one that takes more than is left, stays with the reason until someone
  /// decides about it.
  Future<void> sendPending() async {
    for (final change in pending()) {
      if (change.refusal != null) continue;
      try {
        await _send(change);
        await _drop(change);
      } on NetworkFailure {
        return;
      } on RejectedFailure catch (failure) {
        await _savePending([
          for (final other in pending())
            other.requestId == change.requestId
                ? other.copyWith(refusal: failure.code)
                : other,
        ]);
      }
    }
  }

  Future<void> discard(PendingStockChange change) => _drop(change);

  Future<void> _send(PendingStockChange change) => guard(
    () => _client.rpc<void>(
      'adjust_inventory',
      params: {
        'p_request_id': change.requestId,
        'p_product_id': change.productId,
        'p_delta': change.delta,
        'p_reason': change.reason.wireValue,
        'p_note': change.note,
      },
    ),
  );

  Future<void> _drop(PendingStockChange change) => _savePending([
    for (final other in pending())
      if (other.requestId != change.requestId) other,
  ]);

  Future<void> _savePending(List<PendingStockChange> changes) =>
      _store.setString(
        _outbox,
        jsonEncode([for (final change in changes) change.toJson()]),
      );

  // Car makes and models ------------------------------------------------------

  Future<List<VehicleMake>> makes() => guard(() async {
    final rows = await _client
        .from('vehicle_makes')
        .select()
        .order('name_en', ascending: true);
    return rows.map(VehicleMake.fromJson).toList();
  });

  Future<List<VehicleModel>> models() => guard(() async {
    final rows = await _client
        .from('vehicle_models')
        .select()
        .order('name_en', ascending: true);
    return rows.map(VehicleModel.fromJson).toList();
  });

  /// Adds a make, or a model of [makeId].
  Future<void> addVehicleName({
    String? makeId,
    required String nameAr,
    required String nameEn,
  }) => guard(
    () => _client
        .from(makeId == null ? 'vehicle_makes' : 'vehicle_models')
        .insert({'make_id': ?makeId, 'name_ar': nameAr, 'name_en': nameEn}),
  );

  Future<void> deleteVehicleName({required String id, required bool isMake}) =>
      guard(
        () => _client
            .from(isMake ? 'vehicle_makes' : 'vehicle_models')
            .delete()
            .eq('id', id),
      );
}
