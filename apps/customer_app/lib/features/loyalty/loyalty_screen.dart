import 'dart:async';

import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../sound/sounds.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import '../vehicles/vehicles_screen.dart';
import 'level.dart';

/// Lets the gauge be heard when it stands higher than the last time this
/// device showed it.
class _GrownCard extends ConsumerStatefulWidget {
  const _GrownCard(this.status);

  final LoyaltyStatus status;

  @override
  ConsumerState<_GrownCard> createState() => _GrownCardState();
}

class _GrownCardState extends ConsumerState<_GrownCard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _compare());
  }

  @override
  void didUpdateWidget(_GrownCard old) {
    super.didUpdateWidget(old);
    _compare();
  }

  void _compare() {
    final user = ref.read(userIdProvider);
    if (!mounted || user == null) return;
    final store = ref.read(keyValueStoreProvider);
    final key = 'loyalty.seen.$user';
    final status = widget.status;
    // Free changes count too, as reaching one starts the gauge again.
    final now = status.rewards.length * status.target + status.punches;
    final before = int.tryParse(store.getString(key) ?? '');
    if (now == before) return;
    unawaited(store.setString(key, '$now').catchError((Object _) {}));
    if (before != null && now > before) {
      ref.read(soundsProvider.notifier).play(AppSound.gauge);
    }
  }

  @override
  Widget build(BuildContext context) =>
      LoyaltyCard(status: widget.status, large: true);
}

class LoyaltyScreen extends ConsumerWidget {
  const LoyaltyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final records = serviceRecordsProvider(null);
    return PageFrame(
      title: l10n.loyalty,
      maxWidth: 640,
      onRefresh: () async {
        ref.invalidate(records);
        ref
          ..invalidate(loyaltyProvider)
          ..invalidate(couponsProvider)
          ..invalidate(profileProvider);
        await ref.read(loyaltyProvider.future);
      },
      children: [
        AccountOnly(
          child: AsyncView(
            value: ref.watch(loyaltyProvider),
            onRetry: () => ref.invalidate(loyaltyProvider),
            builder: (status) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _GrownCard(status!),
                const SizedBox(height: Spacing.md),
                Text(l10n.loyaltyRule(status.target)),
                const LevelCard(),
                const MyCoupons(),
                const InviteFriend(),
                if (status.rewards.isNotEmpty) ...[
                  SectionTitle(l10n.rewards),
                  PaddedCard(
                    children: [
                      for (final reward in status.rewards)
                        InfoRow(
                          label: l10n.freeOilChange,
                          value: reward.status == RewardStatus.redeemed
                              ? l10n.rewardUsed(
                                  context.formatDate(reward.redeemedAt!),
                                )
                              : l10n.rewardEarned(
                                  context.formatDate(reward.earnedAt),
                                ),
                        ),
                    ],
                  ),
                ],
                SectionTitle(l10n.history),
                AsyncView(
                  value: ref.watch(records),
                  onRetry: () => ref.invalidate(records),
                  builder: (records) => records.isEmpty
                      ? Text(l10n.historyEmpty)
                      : ServiceRecordList(records),
                ),
                const SizedBox(height: Spacing.lg),
                const _InvitationCard(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _InvitationCard extends ConsumerStatefulWidget {
  const _InvitationCard();

  @override
  ConsumerState<_InvitationCard> createState() => _InvitationCardState();
}

class _InvitationCardState extends ConsumerState<_InvitationCard> {
  final _form = GlobalKey<FormState>();
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _link() async {
    if (!_form.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final linked = CustomerL10n.of(context).linked;
    final problem = await ref
        .read(customerRepositoryProvider)
        .redeemInvitation(_code.text);
    if (problem != null) throw RejectedFailure(problem);
    _code.clear();
    ref
      ..invalidate(loyaltyProvider)
      ..invalidate(vehiclesProvider)
      ..invalidate(serviceRecordsProvider);
    messenger.showSnackBar(SnackBar(content: Text(linked)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return Form(
      key: _form,
      child: PaddedCard(
        children: [
          Text(
            l10n.inviteTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text(l10n.inviteMessage),
          const SizedBox(height: Spacing.md),
          AppTextField(
            controller: _code,
            label: l10n.inviteCode,
            required: true,
            ltr: true,
            maxLength: 20,
          ),
          const SizedBox(height: Spacing.md),
          ActionButton(label: l10n.link, onPressed: _link),
        ],
      ),
    );
  }
}
