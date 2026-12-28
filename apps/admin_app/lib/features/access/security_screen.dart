import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import 'idle_lock.dart';

/// Where this account is signed in, and when the panel locks itself.
class SecurityScreen extends ConsumerWidget {
  const SecurityScreen({super.key});

  Future<void> _end(WidgetRef ref, [String? id]) async {
    try {
      await ref.read(adminAuthRepositoryProvider).endSessions(id);
    } finally {
      ref.invalidate(sessionsProvider);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final sessions = ref.watch(sessionsProvider);
    return PageFrame(
      title: l10n.security,
      maxWidth: 640,
      onRefresh: () => ref.refresh(sessionsProvider.future),
      children: [
        PaddedCard(
          children: [
            Text(
              l10n.lockAfter,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: Spacing.xs),
            Text(l10n.lockHelp),
            const SizedBox(height: Spacing.sm),
            Wrap(
              spacing: Spacing.sm,
              runSpacing: Spacing.sm,
              children: [
                for (final minutes in IdleMinutesController.choices)
                  ChoiceChip(
                    label: Text(l10n.minutes('$minutes')),
                    selected: minutes == ref.watch(idleMinutesProvider),
                    onSelected: (_) => runAction(
                      context,
                      () => ref
                          .read(idleMinutesProvider.notifier)
                          .choose(minutes),
                    ),
                  ),
              ],
            ),
          ],
        ),
        SectionTitle(l10n.devices),
        Text(l10n.devicesHelp),
        const SizedBox(height: Spacing.md),
        AsyncView(
          value: sessions,
          onRetry: () => ref.invalidate(sessionsProvider),
          builder: (sessions) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.sm,
            children: [
              for (final session in sessions)
                _Session(session, onEnd: () => _end(ref, session.id)),
              if (sessions.length > 1)
                ActionButton(
                  label: l10n.endOthers,
                  icon: Icons.phonelink_erase,
                  style: ActionStyle.outlined,
                  success: l10n.endedOthers,
                  onPressed: () => _end(ref),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Session extends StatelessWidget {
  const _Session(this.session, {required this.onEnd});

  final AccountSession session;
  final Future<void> Function() onEnd;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    return PaddedCard(
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: Spacing.sm,
          runSpacing: Spacing.xs,
          children: [
            Text(
              session.device,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (session.isCurrent)
              StatusChip(
                label: l10n.thisDevice,
                color: StatusColors.of(context).success,
              )
            else
              ActionButton(
                label: l10n.endSession,
                style: ActionStyle.text,
                onPressed: onEnd,
              ),
          ],
        ),
        Text(l10n.signedInAt(context.formatDateTime(session.startedAt))),
        Text(l10n.lastSeen(context.formatDateTime(session.lastSeenAt))),
        if (session.ip case final ip?)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(ip, textDirection: TextDirection.ltr),
          ),
      ],
    );
  }
}
