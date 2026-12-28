import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import '../../widgets/common.dart';

/// What the panel's people did, and what each change was.
class AuditLogScreen extends ConsumerStatefulWidget {
  const AuditLogScreen({super.key});

  @override
  ConsumerState<AuditLogScreen> createState() => _AuditLogScreenState();
}

class _AuditLogScreenState extends ConsumerState<AuditLogScreen> {
  String? _actorId;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final staff = ref.watch(staffProvider).value ?? const [];
    final entries = auditProvider(_actorId);
    return PageFrame(
      title: l10n.auditLog,
      maxWidth: 720,
      onRefresh: () => ref.refresh(entries.future),
      children: [
        if (staff.length > 1) ...[
          Wrap(
            spacing: Spacing.sm,
            runSpacing: Spacing.sm,
            children: [
              for (final (id, name) in [
                (null, l10n.all),
                for (final member in staff)
                  (member.userId, member.fullName ?? l10n.noName),
              ])
                ChoiceChip(
                  label: Text(name),
                  selected: id == _actorId,
                  onSelected: (_) => setState(() => _actorId = id),
                ),
            ],
          ),
          const SizedBox(height: Spacing.md),
        ],
        AsyncView(
          value: ref.watch(entries),
          onRetry: () => ref.invalidate(entries),
          builder: (page) => page.items.isEmpty
              ? Text(l10n.noneInPeriod)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.sm,
                  children: [
                    for (final entry in page.items) _Entry(entry),
                    MoreButton(
                      page: page,
                      onMore: () => ref.read(entries.notifier).loadMore(),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _Entry extends StatelessWidget {
  const _Entry(this.entry);

  final AuditEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final theme = Theme.of(context);
    final shared = SharedL10n.of(context);
    String shown(String field, Object? value) => switch (value) {
      null || '' => '—',
      true => '✓',
      false => '✗',
      final String status when field == 'status' =>
        entry.entityType == 'orders'
            ? shared.orderStatus(status)
            : shared.bookingStatus(status),
      final List<Object?> many => many.join('، '),
      _ => '$value',
    };
    return PaddedCard(
      children: [
        Text(
          [
            l10n.auditAction(entry.action),
            l10n.auditEntity(entry.entityType),
            ?entry.label,
          ].join(' · '),
          style: theme.textTheme.titleSmall,
        ),
        Text(
          '${entry.actorName ?? l10n.deletedCustomer} · '
          '${context.formatDateTime(entry.createdAt)}',
          style: theme.textTheme.bodySmall,
        ),
        for (final MapEntry(:key, :value) in entry.changes.entries)
          Text(
            '${l10n.auditField(key)}: ${shown(key, value.first)} ← '
            '${shown(key, value.last)}',
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
      ],
    );
  }
}
