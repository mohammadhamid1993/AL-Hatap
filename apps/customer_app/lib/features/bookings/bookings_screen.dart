import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/customer_l10n.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.bookings,
      children: [
        EmptyState(
          icon: Icons.event_outlined,
          title: l10n.bookingsEmptyTitle,
          message: l10n.bookingsEmptyMessage,
        ),
      ],
    );
  }
}
