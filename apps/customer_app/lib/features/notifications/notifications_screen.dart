import 'dart:async';

import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../push/push_controller.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

/// Opening the page reads everything on it, so the number on the bell goes.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  /// Still marked as new for as long as the page is open.
  final _new = <String>{};
  bool _marking = false;

  bool _isOpen = false;

  /// The page stays alive behind other tabs, where nobody sees it.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isOpen = TickerMode.valuesOf(context).enabled;
    if (isOpen == _isOpen) return;
    _isOpen = isOpen;
    if (!isOpen) return _new.clear();
    final items = ref.read(notificationsProvider).value;
    // Not while the page is being built.
    if (items != null) scheduleMicrotask(() => _read(items));
  }

  Future<void> _read(List<AppNotification> items) async {
    final unread = {
      for (final item in items)
        if (item.readAt == null) item.id,
    };
    if (unread.isEmpty || _marking || !mounted) return;
    setState(() => _new.addAll(unread));
    final profile = await ref.read(profileProvider.future);
    if (profile == null || !mounted) return;
    _marking = true;
    try {
      await ref
          .read(customerRepositoryProvider)
          .markNotificationsRead(profile.id);
      if (mounted) ref.invalidate(notificationsProvider);
    } on AppFailure {
      // Out of reach: they stay unread until the page is opened again.
    } finally {
      _marking = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(notificationsProvider, (_, items) {
      if (items case AsyncData(:final value) when _isOpen) {
        unawaited(_read(value));
      }
    });
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.notifications,
      maxWidth: 640,
      onRefresh: () => ref.refresh(notificationsProvider.future),
      children: [
        AccountOnly(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const PushCard(always: true),
              const _OffersCard(),
              AsyncView(
                value: ref.watch(notificationsProvider),
                onRetry: () => ref.invalidate(notificationsProvider),
                builder: (items) => items.isEmpty
                    ? EmptyState(
                        icon: Icons.notifications_none,
                        title: l10n.notificationsEmptyTitle,
                        message: l10n.notificationsEmptyMessage,
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: Spacing.sm,
                        children: [
                          for (final item in items)
                            _Tile(item, isNew: _new.contains(item.id)),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Asks those who did not agree yet. Offers go to nobody else.
class _OffersCard extends ConsumerWidget {
  const _OffersCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(profileProvider).value?.marketingOptIn ?? true) {
      return const SizedBox.shrink();
    }
    final l10n = CustomerL10n.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.md),
      child: PaddedCard(
        children: [
          Row(
            spacing: Spacing.md,
            children: [
              const Icon(Icons.campaign_outlined),
              Expanded(child: Text(l10n.marketingOffer)),
            ],
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: ActionButton(
              label: l10n.marketingAgree,
              onPressed: () async {
                await ref
                    .read(customerRepositoryProvider)
                    .updateProfile(marketingOptIn: true);
                ref.invalidate(profileProvider);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.item, {required this.isNew});

  final AppNotification item;
  final bool isNew;

  @override
  Widget build(BuildContext context) {
    final target = notificationRoute(item.type, item.entityId);
    return Card(
      child: ListTile(
        leading: Badge(
          isLabelVisible: isNew || item.readAt == null,
          child: Icon(switch (item.type) {
            NotificationType.booking => Icons.event_outlined,
            NotificationType.order => Icons.receipt_long_outlined,
            NotificationType.loyalty => Icons.redeem_outlined,
            NotificationType.offer => Icons.campaign_outlined,
            NotificationType.reminder => Icons.oil_barrel_outlined,
            NotificationType.product => Icons.sell_outlined,
            NotificationType.service => Icons.car_repair_outlined,
            NotificationType.extra => Icons.build_outlined,
            NotificationType.message => Icons.mail_outline,
            NotificationType.productComment ||
            NotificationType.serviceComment => Icons.chat_bubble_outline,
            NotificationType.referral => Icons.group_add_outlined,
            _ => Icons.notifications_outlined,
          }),
        ),
        title: Text(context.pick(item.titleAr, item.titleEn)),
        subtitle: Text(
          '${context.pick(item.bodyAr, item.bodyEn)}\n'
          '${context.formatDateTime(item.createdAt)}',
        ),
        onTap: target == null ? null : () => context.go(target),
      ),
    );
  }
}
