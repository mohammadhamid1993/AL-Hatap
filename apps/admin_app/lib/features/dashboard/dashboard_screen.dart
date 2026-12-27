import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../shell/admin_section.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.dashboard,
      children: [
        const ConnectionNotice(),
        EmptyState(
          icon: AdminSection.dashboard.icon,
          title: l10n.sectionEmptyTitle,
          message: l10n.sectionEmptyMessage,
        ),
      ],
    );
  }
}
