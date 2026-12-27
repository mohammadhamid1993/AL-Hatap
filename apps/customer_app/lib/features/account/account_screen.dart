import 'package:design_system/design_system.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.account,
      maxWidth: 640,
      children: [
        EmptyState(
          icon: Icons.person_outline,
          title: l10n.accountEmptyTitle,
          message: l10n.accountEmptyMessage,
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.tune),
            title: Text(SharedL10n.of(context).settings),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go(Routes.settings),
          ),
        ),
      ],
    );
  }
}
