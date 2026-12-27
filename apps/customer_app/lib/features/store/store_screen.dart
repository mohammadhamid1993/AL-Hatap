import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/customer_l10n.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.store,
      children: [
        EmptyState(
          icon: Icons.storefront_outlined,
          title: l10n.storeEmptyTitle,
          message: l10n.storeEmptyMessage,
        ),
      ],
    );
  }
}
