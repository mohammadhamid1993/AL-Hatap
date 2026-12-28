import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import '../../widgets/common.dart';

/// Who may open the panel, and which parts of it.
class StaffScreen extends ConsumerWidget {
  const StaffScreen({super.key});

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref, [
    StaffMember? member,
  ]) async {
    final l10n = AdminL10n.of(context);
    final phone = TextEditingController(
      text: localIraqiPhone(member?.phone ?? ''),
    );
    final areas = {...?member?.permissions};
    var active = member?.isActive ?? true;
    final saved = await showFormDialog(
      context,
      title: member == null ? l10n.newStaff : member.fullName ?? l10n.staff,
      fields: (context, setState) => [
        if (member == null) ...[
          Text(l10n.newStaffHelp),
          PhoneField(controller: phone),
        ],
        Text(l10n.staffMay, style: Theme.of(context).textTheme.titleSmall),
        FormField<void>(
          validator: (_) =>
              areas.isEmpty ? SharedL10n.of(context).fieldRequired : null,
          builder: (field) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final area in StaffArea.values)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(l10n.staffArea(area.name)),
                  value: areas.contains(area),
                  onChanged: (value) => setState(
                    () => value! ? areas.add(area) : areas.remove(area),
                  ),
                ),
              if (field.errorText case final error?)
                Text(
                  error,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        ),
        if (member != null)
          Toggle(
            label: l10n.staffActive,
            value: active,
            onChanged: (value) => setState(() => active = value),
          ),
      ],
      onSave: () => ref
          .read(adminAuthRepositoryProvider)
          .saveStaff(phone: phone.text, areas: areas, isActive: active),
    );
    if (saved) ref.invalidate(staffProvider);
  }

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    StaffMember member,
  ) async {
    final l10n = AdminL10n.of(context);
    if (!await confirm(
      context,
      title: member.fullName ?? l10n.staff,
      message: l10n.removeStaffMessage,
      action: l10n.removeStaff,
    )) {
      return;
    }
    await ref.read(adminAuthRepositoryProvider).removeStaff(member.userId);
    ref.invalidate(staffProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.staff,
      maxWidth: 720,
      onRefresh: () => ref.refresh(staffProvider.future),
      actions: [
        FilledButton.icon(
          onPressed: () => _edit(context, ref),
          icon: const Icon(Icons.add),
          label: Text(l10n.newStaff),
        ),
      ],
      children: [
        AsyncView(
          value: ref.watch(staffProvider),
          onRetry: () => ref.invalidate(staffProvider),
          builder: (staff) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.md,
            children: [
              for (final member in staff)
                PaddedCard(
                  children: [
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      spacing: Spacing.sm,
                      runSpacing: Spacing.xs,
                      children: [
                        Text(
                          member.fullName ?? l10n.noName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        if (member.isOwner)
                          StatusChip(
                            label: l10n.owner,
                            color: StatusColors.of(context).success,
                          )
                        else if (!member.isActive)
                          StatusChip(
                            label: l10n.blocked,
                            color: Theme.of(context).colorScheme.error,
                          ),
                      ],
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        localIraqiPhone(member.phone ?? ''),
                        textDirection: TextDirection.ltr,
                      ),
                    ),
                    Text(
                      member.isOwner
                          ? l10n.ownerMay
                          : member.permissions
                                .map((area) => l10n.staffArea(area.name))
                                .join(' · '),
                    ),
                    if (member.lastSeenAt case final seen?)
                      Text(
                        l10n.lastSeen(context.formatDateTime(seen)),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    if (!member.isOwner)
                      Wrap(
                        spacing: Spacing.sm,
                        children: [
                          TextButton(
                            onPressed: () => _edit(context, ref, member),
                            child: Text(l10n.editStaff),
                          ),
                          ActionButton(
                            label: l10n.removeStaff,
                            style: ActionStyle.text,
                            onPressed: () => _remove(context, ref, member),
                          ),
                        ],
                      ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}
