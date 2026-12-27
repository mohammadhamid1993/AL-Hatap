import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';

import '../l10n/admin_l10n.dart';
import '../shell/admin_section.dart';

/// A section whose screen is built in phase 5.
class PendingSectionScreen extends StatelessWidget {
  const PendingSectionScreen({required this.section, super.key});

  final AdminSection section;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: section.label(context),
      children: [
        EmptyState(
          icon: section.icon,
          title: l10n.sectionEmptyTitle,
          message: l10n.sectionEmptyMessage,
        ),
      ],
    );
  }
}
