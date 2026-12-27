import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';

import 'providers.dart';
import 'theme_controller.dart';

/// Start page for phase 1. It shows only what really works, and each app
/// replaces it with its own home in phases 4 and 5.
class FoundationScreen extends ConsumerWidget {
  const FoundationScreen({required this.appName, super.key});

  final String appName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(actions: const [_ThemeButton()]),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: Spacing.maxContentWidth,
              ),
              child: Column(
                spacing: Spacing.sm,
                children: [
                  Text(
                    'مركز الحطاب لخدمة السيارات',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    appName,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: Spacing.lg),
                  _ConfigNotice(status: ref.watch(configStatusProvider)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ThemeButton extends ConsumerWidget {
  const _ThemeButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeControllerProvider) == ThemePreference.dark;
    return IconButton(
      tooltip: isDark ? 'الوضع النهاري' : 'الوضع الداكن',
      icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
      onPressed: () async {
        final messenger = ScaffoldMessenger.of(context);
        final result = await ref
            .read(themeControllerProvider.notifier)
            .toggle();
        if (result is Failed<void> && messenger.mounted) {
          messenger.showSnackBar(
            const SnackBar(
              content: Text('تغيّر المظهر، لكن تعذّر حفظه على هذا الجهاز.'),
            ),
          );
        }
      },
    );
  }
}

class _ConfigNotice extends StatelessWidget {
  const _ConfigNotice({required this.status});

  final ConfigStatus status;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (icon, message) = switch (status) {
      ConfigMissing() => (
        Icons.cloud_off_outlined,
        'التطبيق غير مربوط بالخادم بعد.',
      ),
      ConfigInvalid(:final keys) => (
        Icons.error_outline,
        'إعدادات الخادم غير صالحة: ${keys.join('، ')}',
      ),
      ConfigReady() => (
        Icons.settings_outlined,
        'إعدادات الخادم موجودة، ولم يُفعَّل الاتصال بعد.',
      ),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Row(
          spacing: Spacing.md,
          children: [
            Icon(icon, color: scheme.onSurfaceVariant),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}
