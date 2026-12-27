import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/customer_l10n.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.services,
      children: [
        EmptyState(
          icon: Icons.car_repair_outlined,
          title: l10n.servicesEmptyTitle,
          message: l10n.servicesEmptyMessage,
        ),
      ],
    );
  }
}
