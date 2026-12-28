import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:services/services.dart';
import 'package:supabase/supabase.dart' show SupabaseClient;

/// Overridden by `bootstrap` once device storage is open.
final keyValueStoreProvider = Provider<KeyValueStore>(
  (ref) => throw StateError('keyValueStoreProvider must be overridden'),
);

final configStatusProvider = Provider<ConfigStatus>((ref) => readBuildConfig());

/// Overridden by `bootstrap` when this build is configured. Without it the app
/// shows only [ConfigStatus].
final supabaseClientProvider = Provider<SupabaseClient>(
  (ref) => throw StateError('supabaseClientProvider must be overridden'),
);

final deviceServicesProvider = Provider<DeviceServices>(
  (ref) => const PluginDeviceServices(),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => LocalSettingsRepository(ref.watch(keyValueStoreProvider)),
);

final offlineCacheProvider = Provider<OfflineCache>(
  (ref) => OfflineCache(ref.watch(keyValueStoreProvider)),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(offlineCacheProvider),
  ),
);

final catalogRepositoryProvider = Provider<CatalogRepository>(
  (ref) => CatalogRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(offlineCacheProvider),
  ),
);

final bookingRepositoryProvider = Provider<BookingRepository>(
  (ref) => BookingRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(offlineCacheProvider),
  ),
);

final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => OrderRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(offlineCacheProvider),
  ),
);

final commentRepositoryProvider = Provider<CommentRepository>(
  (ref) => CommentRepository(ref.watch(supabaseClientProvider)),
);

final changesRepositoryProvider = Provider<ChangesRepository>(
  (ref) => ChangesRepository(ref.watch(supabaseClientProvider)),
);

/// The signed-in user's id, or null for a guest.
final userIdProvider = NotifierProvider<UserIdController, String?>(
  UserIdController.new,
);

class UserIdController extends Notifier<String?> {
  @override
  String? build() {
    final auth = ref.watch(authRepositoryProvider);
    final subscription = auth.watchUserId().listen((id) => state = id);
    ref.onDispose(subscription.cancel);
    return auth.userId;
  }
}

final serviceCategoriesProvider = FutureProvider<List<ServiceCategory>>(
  (ref) => ref.watch(catalogRepositoryProvider).serviceCategories(),
);

final servicesProvider = FutureProvider<List<CarService>>(
  (ref) => ref.watch(catalogRepositoryProvider).services(),
);

final productCategoriesProvider = FutureProvider<List<ProductCategory>>(
  (ref) => ref.watch(catalogRepositoryProvider).productCategories(),
);

final vehicleMakesProvider = FutureProvider<List<VehicleMake>>(
  (ref) => ref.watch(catalogRepositoryProvider).vehicleMakes(),
);

final vehicleModelsProvider = FutureProvider<List<VehicleModel>>(
  (ref) => ref.watch(catalogRepositoryProvider).vehicleModels(),
);

final levelsProvider = FutureProvider<List<CustomerLevel>>(
  (ref) => ref.watch(catalogRepositoryProvider).levels(),
);

final centreProvider = FutureProvider<CentreInfo>(
  (ref) => ref.watch(catalogRepositoryProvider).centre(),
);
