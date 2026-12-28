import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/customer_l10n.dart';

enum ProgressTab { all, active, done }

/// Narrows a list of bookings or orders to those that still go on or not.
class ProgressTabs extends StatefulWidget {
  const ProgressTabs({required this.builder, super.key});

  final List<Widget> Function(ProgressTab tab) builder;

  @override
  State<ProgressTabs> createState() => _ProgressTabsState();
}

class _ProgressTabsState extends State<ProgressTabs> {
  ProgressTab _tab = ProgressTab.all;

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final items = widget.builder(_tab);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            for (final tab in ProgressTab.values)
              ChoiceChip(
                label: Text(switch (tab) {
                  ProgressTab.all => l10n.tabAll,
                  ProgressTab.active => l10n.tabActive,
                  ProgressTab.done => l10n.tabDone,
                }),
                selected: tab == _tab,
                onSelected: (_) => setState(() => _tab = tab),
              ),
          ],
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Column(
            key: ValueKey(_tab),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.md,
            children: items.isEmpty
                ? [
                    Padding(
                      padding: const EdgeInsets.all(Spacing.xl),
                      child: Text(
                        l10n.nothingInTab,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ]
                : items,
          ),
        ),
      ],
    );
  }
}
