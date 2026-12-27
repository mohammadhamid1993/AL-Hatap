import 'package:design_system/design_system.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.homeTitle,
      children: [
        BrandHero(
          title: SharedL10n.of(context).centerName,
          message: l10n.homeMessage,
          actions: [
            FilledButton(
              onPressed: () => context.go(Routes.services),
              child: Text(l10n.browseServices),
            ),
            OutlinedButton(
              onPressed: () => context.go(Routes.store),
              child: Text(l10n.openStore),
            ),
          ],
        ),
        const SizedBox(height: Spacing.md),
        const ConnectionNotice(),
      ],
    );
  }
}
