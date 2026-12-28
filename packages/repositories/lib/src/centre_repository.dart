import 'package:models/models.dart';
import 'package:supabase/supabase.dart';

import 'remote.dart';

/// How the centre works, and what it earned.
class CentreRepository {
  const CentreRepository(this._client, this._cache);

  static const pageSize = 50;

  final SupabaseClient _client;
  final OfflineCache _cache;

  Future<void> updateCentre(CentreInfo info) =>
      _updateOnly('app_settings', info.toJson());

  Future<void> updateBooking(BookingSettings settings) =>
      _updateOnly('booking_settings', settings.toJson());

  Future<DeliverySettings> delivery() => guard(
    () async => DeliverySettings.fromJson(
      await _client.from('delivery_settings').select().single(),
    ),
  );

  Future<void> updateDelivery(DeliverySettings settings) =>
      _updateOnly('delivery_settings', settings.toJson());

  // These tables hold one row, whose id is always true.
  Future<void> _updateOnly(String table, Json values) =>
      guard(() => _client.from(table).update(values).eq('id', true));

  Future<List<Governorate>> governorates() => guard(() async {
    final rows = await _client
        .from('governorates')
        .select()
        .order('sort_order', ascending: true);
    return rows.map(Governorate.fromJson).toList();
  });

  /// A null [fee] means the usual one.
  Future<void> updateGovernorate(
    String id, {
    required int? fee,
    required bool isEnabled,
  }) => guard(
    () => _client
        .from('governorates')
        .update({'fee_override': fee, 'is_enabled': isEnabled})
        .eq('id', id),
  );

  /// Times are `HH:mm`.
  Future<void> addHours(int weekday, String opensAt, String closesAt) => guard(
    () => _client.from('business_hours').insert({
      'weekday': weekday,
      'opens_at': opensAt,
      'closes_at': closesAt,
    }),
  );

  Future<void> deleteHours(String id) =>
      guard(() => _client.from('business_hours').delete().eq('id', id));

  Future<List<Holiday>> holidays() => guard(() async {
    final rows = await _client
        .from('holidays')
        .select()
        .order('starts_on', ascending: true);
    return rows.map(Holiday.fromJson).toList();
  });

  Future<void> addHoliday({
    required DateTime from,
    required DateTime to,
    required String nameAr,
    String? nameEn,
  }) => guard(
    () => _client.from('holidays').insert({
      'starts_on': _date(from),
      'ends_on': _date(to),
      'name_ar': nameAr,
      'name_en': nameEn,
    }),
  );

  Future<void> deleteHoliday(String id) =>
      guard(() => _client.from('holidays').delete().eq('id', id));

  // Figures -------------------------------------------------------------------

  Future<Dashboard> dashboard(DateTime from, DateTime to) async {
    final rows = await _cache.read(
      'panel.dashboard.${_date(from)}.${_date(to)}',
      () async => [
        await _client.rpc<Json>('dashboard_summary', params: _period(from, to)),
      ],
      personal: true,
    );
    return Dashboard.fromJson(rows.single);
  }

  Future<List<DailyReport>> daily(DateTime from, DateTime to) =>
      _report('report_daily', from, to, DailyReport.fromJson);

  Future<List<TopItem>> topProducts(DateTime from, DateTime to) =>
      _report('report_top_products', from, to, TopItem.fromJson);

  Future<List<TopItem>> topServices(DateTime from, DateTime to) =>
      _report('report_top_services', from, to, TopItem.fromJson);

  Future<List<T>> _report<T>(
    String name,
    DateTime from,
    DateTime to,
    T Function(Json) parse,
  ) async => [
    for (final row in await _cache.read(
      'panel.$name.${_date(from)}.${_date(to)}',
      () async => (await _client.rpc<List<dynamic>>(
        name,
        params: _period(from, to),
      )).cast<Json>(),
      personal: true,
    ))
      parse(row),
  ];

  /// Newest first, older than the entry [before].
  Future<List<AuditEntry>> audit({int? before, String? actorId}) =>
      guard(() async {
        final rows = await _client.rpc<List<dynamic>>(
          'activity_log',
          params: {'p_before': before, 'p_actor': actorId, 'p_limit': pageSize},
        );
        return rows.cast<Json>().map(AuditEntry.fromJson).toList();
      });

  Future<void> saveLevels(List<CustomerLevel> levels) => guard(
    () => _client.rpc<void>(
      'save_customer_levels',
      params: {
        'p_levels': [for (final level in levels) level.toJson()],
      },
    ),
  );

  static Json _period(DateTime from, DateTime to) => {
    'p_from': _date(from),
    'p_to': _date(to),
  };

  static String _date(DateTime day) => day.toIso8601String().substring(0, 10);
}
