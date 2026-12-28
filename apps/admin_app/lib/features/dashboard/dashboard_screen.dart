import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/period_picker.dart';
import '../bookings/booking_card.dart';
import '../orders/order_card.dart';
import 'alerts_screen.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  Period _period = (from: baghdadToday(), to: baghdadToday());

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final summary = dashboardProvider(_period);
    final reports = ref.may(StaffArea.reports);
    return PageFrame(
      title: l10n.dashboard,
      actions: const [AlertsBell()],
      onRefresh: () async {
        ref
          ..invalidate(summary)
          ..invalidate(ordersProvider(OrderFilter.waiting))
          ..invalidate(waitingBookingsProvider);
        await ref.read(summary.future);
      },
      children: [
        if (ref.may(StaffArea.bookings)) const _WaitingBookings(),
        if (ref.may(StaffArea.orders)) const _WaitingOrders(),
        const SizedBox(height: Spacing.md),
        AsyncView(
          value: ref.watch(summary),
          onRetry: () => ref.invalidate(summary),
          builder: (data) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Attention(data),
              const SizedBox(height: Spacing.lg),
              PeriodPicker(
                value: _period,
                onChanged: (period) => setState(() => _period = period),
              ),
              const SizedBox(height: Spacing.md),
              _Figures(data),
            ],
          ),
        ),
        const SizedBox(height: Spacing.md),
        if (reports)
          ResponsiveGrid(
            minItemWidth: 320,
            children: [
              TopList(
                title: l10n.topProducts,
                value: ref.watch(topProductsProvider(_period)),
                onRetry: () => ref.invalidate(topProductsProvider(_period)),
                limit: 5,
              ),
              TopList(
                title: l10n.topServices,
                value: ref.watch(topServicesProvider(_period)),
                onRetry: () => ref.invalidate(topServicesProvider(_period)),
                limit: 5,
              ),
            ],
          ),
      ],
    );
  }
}

/// Left out while nothing waits: the figures below say so already.
class _WaitingBookings extends ConsumerWidget {
  const _WaitingBookings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookings = ref.watch(waitingBookingsProvider).value ?? const [];
    if (bookings.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(AdminL10n.of(context).waitingBookings),
        ResponsiveGrid(
          minItemWidth: 320,
          children: [
            for (final booking in bookings.take(6)) BookingCard(booking),
          ],
        ),
      ],
    );
  }
}

class _WaitingOrders extends ConsumerWidget {
  const _WaitingOrders();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders =
        ref.watch(ordersProvider(OrderFilter.waiting)).value?.items ?? const [];
    if (orders.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(AdminL10n.of(context).waitingOrders),
        ResponsiveGrid(
          minItemWidth: 320,
          children: [for (final order in orders.take(6)) OrderCard(order)],
        ),
      ],
    );
  }
}

/// What needs someone now, whatever the period.
class _Attention extends ConsumerWidget {
  const _Attention(this.data);

  final Dashboard data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return ResponsiveGrid(
      minItemWidth: 150,
      children: [
        for (final (area, label, count, route) in [
          (
            StaffArea.orders,
            l10n.waitingOrders,
            data.ordersWaiting,
            Routes.orders,
          ),
          (
            StaffArea.bookings,
            l10n.waitingBookings,
            data.bookingsWaiting,
            Routes.bookings,
          ),
          (
            StaffArea.catalog,
            l10n.lowStock,
            data.lowStockProducts,
            Routes.inventory,
          ),
          (
            StaffArea.customers,
            l10n.passwordRequests,
            data.passwordRequestsWaiting,
            Routes.passwordRequests,
          ),
        ])
          if (ref.may(area))
            PaddedCard(
              onTap: () => context.go(route),
              children: [
                Text(
                  '$count',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: count > 0
                        ? Theme.of(context).colorScheme.secondary
                        : null,
                  ),
                ),
                Text(label),
              ],
            ),
      ],
    );
  }
}

class _Figures extends StatelessWidget {
  const _Figures(this.data);

  final Dashboard data;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final titles = Theme.of(context).textTheme.titleMedium;
    return ResponsiveGrid(
      minItemWidth: 260,
      children: [
        if (data.revenue case final revenue?)
          PaddedCard(
            children: [
              Text(l10n.revenue, style: titles),
              InfoRow(
                label: l10n.revenueProducts,
                value: context.money(revenue.products),
              ),
              InfoRow(
                label: shared.deliveryFee,
                value: context.money(revenue.delivery),
              ),
              InfoRow(
                label: l10n.revenueServices,
                value: context.money(revenue.services),
              ),
              InfoRow(
                label: shared.total,
                value: context.money(revenue.total),
                emphasized: true,
              ),
              Text(
                l10n.revenueNote,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        PaddedCard(
          children: [
            Text(l10n.orders, style: titles),
            for (final status in OrderStatus.values)
              if (data.ordersByStatus[status.wireValue] case final count?)
                InfoRow(
                  label: shared.orderStatus(status.wireValue),
                  value: '$count',
                ),
            if (data.ordersByStatus.isEmpty) Text(l10n.noneInPeriod),
          ],
        ),
        PaddedCard(
          children: [
            Text(l10n.bookings, style: titles),
            for (final status in BookingStatus.values)
              if (data.bookingsByStatus[status.wireValue] case final count?)
                InfoRow(
                  label: shared.bookingStatus(status.wireValue),
                  value: '$count',
                ),
            if (data.bookingsByStatus.isEmpty) Text(l10n.noneInPeriod),
          ],
        ),
        PaddedCard(
          children: [
            Text(l10n.customers, style: titles),
            InfoRow(label: l10n.newCustomers, value: '${data.newCustomers}'),
            InfoRow(
              label: l10n.totalCustomers,
              value: '${data.totalCustomers}',
            ),
          ],
        ),
      ],
    );
  }
}
