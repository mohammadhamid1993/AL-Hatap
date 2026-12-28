import 'package:models/models.dart';
import 'package:supabase/supabase.dart';

import 'remote.dart';

/// What to look for in the store. A null field does not narrow the search.
class ProductQuery {
  const ProductQuery({
    this.text = '',
    this.categoryId,
    this.vehicle,
    this.featuredOnly = false,
  });

  final String text;
  final String? categoryId;

  /// Keeps products that fit this car. One typed by hand cannot be matched.
  final Vehicle? vehicle;
  final bool featuredOnly;

  @override
  bool operator ==(Object other) =>
      other is ProductQuery &&
      other.text == text &&
      other.categoryId == categoryId &&
      other.vehicle?.id == vehicle?.id &&
      other.featuredOnly == featuredOnly;

  @override
  int get hashCode => Object.hash(text, categoryId, vehicle?.id, featuredOnly);
}

class CatalogRepository {
  const CatalogRepository(this._client, this._cache);

  static const pageSize = 24;
  static const _productColumns =
      '*, product_images(*), product_vehicle_compatibility(*)';

  final SupabaseClient _client;
  final OfflineCache _cache;

  String imageUrl(String path) =>
      _client.storage.from('catalog').getPublicUrl(path);

  String avatarUrl(String path) =>
      _client.storage.from('avatars').getPublicUrl(path);

  Future<List<ServiceCategory>> serviceCategories() async => [
    for (final row in await _cache.read(
      'service_categories',
      () => _client
          .from('service_categories')
          .select()
          .eq('is_active', true)
          .order('sort_order', ascending: true),
    ))
      ServiceCategory.fromJson(row),
  ];

  Future<List<CarService>> services() async => [
    for (final row in await _cache.read(
      'services',
      () => _client
          .from('services')
          .select('*, service_images(*), service_categories!inner(is_active)')
          .eq('is_active', true)
          .eq('service_categories.is_active', true)
          .order('sort_order', ascending: true)
          .order('name_ar', ascending: true)
          .order(
            'sort_order',
            ascending: true,
            referencedTable: 'service_images',
          ),
    ))
      CarService.fromJson(row),
  ];

  Future<List<ProductCategory>> productCategories() async => [
    for (final row in await _cache.read(
      'product_categories',
      () => _client
          .from('product_categories')
          .select()
          .eq('is_active', true)
          .order('sort_order', ascending: true),
    ))
      ProductCategory.fromJson(row),
  ];

  Future<List<Product>> products(ProductQuery query, {int page = 0}) async {
    Future<List<Json>> fetch() {
      final vehicle = query.vehicle;
      var filter = _client
          .rpc<List<dynamic>>(
            'search_products',
            params: {
              'p_query': query.text.trim(),
              'p_category_id': query.categoryId,
              'p_make_id': vehicle?.makeId,
              'p_model_id': vehicle?.modelId,
              'p_year': vehicle?.year,
            },
          )
          .eq('is_active', true);
      if (query.featuredOnly) filter = filter.eq('is_featured', true);
      return filter
          .select(_productColumns)
          .order('created_at')
          .order('id')
          .order(
            'sort_order',
            ascending: true,
            referencedTable: 'product_images',
          )
          .range(page * pageSize, (page + 1) * pageSize - 1);
    }

    // Free-text searches would fill the device with one-off copies.
    final rows = query.text.trim().isEmpty && query.vehicle == null
        ? await _cache.read(
            'products.${query.categoryId}.${query.featuredOnly}.$page',
            fetch,
          )
        : await guard(fetch);
    return rows.map(Product.fromJson).toList();
  }

  /// Products no longer for sale are left out.
  /// [copy] names the offline copy, one for each list of ids.
  Future<List<Product>> productsById(
    List<String> ids, {
    String copy = 'ids',
  }) async {
    if (ids.isEmpty) return const [];
    final rows = await _cache.read(
      'products.$copy',
      () => _client
          .from('products')
          .select(_productColumns)
          .inFilter('id', ids)
          .eq('is_active', true),
      personal: true,
    );
    return [
      for (final row in rows)
        if (ids.contains(row['id'])) Product.fromJson(row),
    ];
  }

  /// Null when it is not for sale.
  Future<Product?> product(String id) async {
    final rows = await _cache.read(
      'product.$id',
      () => _client
          .from('products')
          .select(_productColumns)
          .eq('id', id)
          .eq('is_active', true)
          .order(
            'sort_order',
            ascending: true,
            referencedTable: 'product_images',
          ),
    );
    return rows.isEmpty ? null : Product.fromJson(rows.single);
  }

  Future<List<Offer>> offers() async {
    final rows = await _cache.read(
      'offers',
      () => _client
          .from('banners')
          .select()
          .eq('is_active', true)
          .order('sort_order', ascending: true)
          .order('starts_at'),
    );
    final now = DateTime.now();
    // Checked again here because an offline copy can outlive the offer.
    return [
      for (final offer in rows.map(Offer.fromJson))
        if (!offer.startsAt.isAfter(now) &&
            !(offer.endsAt?.isBefore(now) ?? false))
          offer,
    ];
  }

  Future<List<VehicleMake>> vehicleMakes() async => [
    for (final row in await _cache.read(
      'vehicle_makes',
      () => _client
          .from('vehicle_makes')
          .select()
          .eq('is_active', true)
          .order('name_en', ascending: true),
    ))
      VehicleMake.fromJson(row),
  ];

  Future<List<VehicleModel>> vehicleModels() async => [
    for (final row in await _cache.read(
      'vehicle_models',
      () => _client
          .from('vehicle_models')
          .select()
          .eq('is_active', true)
          .order('name_en', ascending: true),
    ))
      VehicleModel.fromJson(row),
  ];

  Future<List<CustomerLevel>> levels() async => [
    for (final row in await _cache.read(
      'customer_levels',
      () => _client
          .from('customer_levels')
          .select()
          .order('min_visits', ascending: true),
    ))
      CustomerLevel.fromJson(row),
  ];

  Future<CentreInfo> centre() async {
    final rows = await _cache.read(
      'app_settings',
      () => _client.from('app_settings').select(),
    );
    return CentreInfo.fromJson(rows.single);
  }
}
