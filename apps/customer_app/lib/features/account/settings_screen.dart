import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:shared/shared.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => PageFrame(
    title: SharedL10n.of(context).settings,
    maxWidth: 640,
    children: const [SettingsPanel()],
  );
}
