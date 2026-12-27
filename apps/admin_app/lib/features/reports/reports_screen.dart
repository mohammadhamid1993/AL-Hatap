import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import '../../widgets/period_picker.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  late Period _period = () {
    final today = baghdadToday();
    return (from: DateTime(today.year, today.month, today.day - 6), to: today);
  }();

  Future<void> _export() async {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    String name(TopItem item) => context.pick(item.nameAr, item.nameEn);
    final (days, products, services, summary) = await (
      ref.read(dailyReportProvider(_period).future),
      ref.read(topProductsProvider(_period).future),
      ref.read(topServicesProvider(_period).future),
      ref.read(dashboardProvider(_period).future),
    ).wait;
    String day(DateTime date) => date.toIso8601String().substring(0, 10);
    final csv = toCsv([
      [
        l10n.date,
        l10n.ordersCompleted,
        l10n.revenueProducts,
        shared.deliveryFee,
        l10n.servicesDone,
        l10n.revenueServices,
        shared.total,
      ],
      for (final row in days)
        [
          day(row.day),
          row.ordersCompleted,
          row.productsRevenue,
          row.deliveryRevenue,
          row.servicesCompleted,
          row.servicesRevenue,
          row.total,
        ],
      const [],
      [l10n.topProducts, l10n.quantity, l10n.revenue],
      for (final item in products) [name(item), item.count, item.revenue],
      const [],
      [l10n.topServices, l10n.times, l10n.revenue],
      for (final item in services) [name(item), item.count, item.revenue],
      const [],
      [l10n.orders, l10n.count],
      for (final MapEntry(:key, :value) in summary.ordersByStatus.entries)
        [shared.orderStatus(key), value],
      const [],
      [l10n.bookings, l10n.count],
      for (final MapEntry(:key, :value) in summary.bookingsByStatus.entries)
        [shared.bookingStatus(key), value],
    ]);
    await ref
        .read(deviceServicesProvider)
        .shareFile(
          'al-hatap-${day(_period.from)}-${day(_period.to)}.csv',
          'text/csv',
          csv,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final daily = dailyReportProvider(_period);
    final summary = dashboardProvider(_period);
    final products = topProductsProvider(_period);
    final services = topServicesProvider(_period);
    return PageFrame(
      title: l10n.reports,
      actions: [
        ActionButton(
          label: l10n.exportCsv,
          icon: Icons.download_outlined,
          style: ActionStyle.outlined,
          onPressed: _export,
        ),
      ],
      onRefresh: () async {
        ref
          ..invalidate(summary)
          ..invalidate(products)
          ..invalidate(services)
          ..invalidate(daily);
        await ref.read(daily.future);
      },
      children: [
        PeriodPicker(
          value: _period,
          onChanged: (period) => setState(() => _period = period),
        ),
        const SizedBox(height: Spacing.md),
        AsyncView(
          value: ref.watch(daily),
          onRetry: () => ref.invalidate(daily),
          builder: _Daily.new,
        ),
        const SizedBox(height: Spacing.md),
        ResponsiveGrid(
          minItemWidth: 300,
          children: [
            TopList(
              title: l10n.topProducts,
              value: ref.watch(products),
              onRetry: () => ref.invalidate(products),
            ),
            TopList(
              title: l10n.topServices,
              value: ref.watch(services),
              onRetry: () => ref.invalidate(services),
            ),
            for (final (title, counts) in [
              (
                l10n.orders,
                {
                  for (final MapEntry(:key, :value)
                      in (ref.watch(summary).value?.ordersByStatus ?? {})
                          .entries)
                    shared.orderStatus(key): value,
                },
              ),
              (
                l10n.bookings,
                {
                  for (final MapEntry(:key, :value)
                      in (ref.watch(summary).value?.bookingsByStatus ?? {})
                          .entries)
                    shared.bookingStatus(key): value,
                },
              ),
            ])
              PaddedCard(
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  AsyncView(
                    value: ref.watch(summary),
                    onRetry: () => ref.invalidate(summary),
                    builder: (_) => counts.isEmpty
                        ? Text(l10n.noneInPeriod)
                        : Column(
                            children: [
                              for (final MapEntry(:key, :value)
                                  in counts.entries)
                                InfoRow(label: key, value: '$value'),
                            ],
                          ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

class _Daily extends StatelessWidget {
  const _Daily(this.days);

  final List<DailyReport> days;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    int sum(int Function(DailyReport day) of) =>
        days.fold(0, (total, day) => total + of(day));
    // Days without income only push the others apart.
    final shown = days.where(
      (d) => d.ordersCompleted > 0 || d.servicesCompleted > 0,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        PaddedCard(
          children: [
            Text(l10n.revenue, style: Theme.of(context).textTheme.titleMedium),
            InfoRow(
              label: l10n.revenueProducts,
              value: context.money(sum((d) => d.productsRevenue)),
            ),
            InfoRow(
              label: shared.deliveryFee,
              value: context.money(sum((d) => d.deliveryRevenue)),
            ),
            InfoRow(
              label: l10n.revenueServices,
              value: context.money(sum((d) => d.servicesRevenue)),
            ),
            InfoRow(
              label: shared.total,
              value: context.money(sum((d) => d.total)),
              emphasized: true,
            ),
            Text(
              l10n.revenueNote,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        if (shown.isEmpty)
          Text(l10n.noneInPeriod)
        else
          Card(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text(l10n.date)),
                  for (final label in [
                    l10n.ordersCompleted,
                    l10n.revenueProducts,
                    shared.deliveryFee,
                    l10n.servicesDone,
                    l10n.revenueServices,
                    shared.total,
                  ])
                    DataColumn(label: Text(label), numeric: true),
                ],
                rows: [
                  for (final day in shown)
                    DataRow(
                      cells: [
                        DataCell(Text(context.formatDay(day.day))),
                        for (final text in [
                          '${day.ordersCompleted}',
                          context.money(day.productsRevenue),
                          context.money(day.deliveryRevenue),
                          '${day.servicesCompleted}',
                          context.money(day.servicesRevenue),
                          context.money(day.total),
                        ])
                          DataCell(Text(text)),
                      ],
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
