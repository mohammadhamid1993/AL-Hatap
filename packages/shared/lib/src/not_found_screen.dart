import 'package:design_system/design_system.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: Spacing.lg,
        children: [
          Text(
            'هذه الصفحة غير موجودة',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          FilledButton(
            onPressed: () => context.go('/'),
            child: const Text('العودة إلى الرئيسية'),
          ),
        ],
      ),
    ),
  );
}
