import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';

import '../l10n/shared_l10n.dart';
import 'settings_controllers.dart';

/// Root widget shared by both apps; each supplies its title, routes and
/// translations.
class AlHatapApp extends ConsumerWidget {
  const AlHatapApp({
    required this.title,
    required this.router,
    required this.localizationsDelegate,
    super.key,
  });

  final String Function(BuildContext context) title;
  final GoRouter router;
  final LocalizationsDelegate<Object> localizationsDelegate;

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    onGenerateTitle: title,
    debugShowCheckedModeBanner: false,
    routerConfig: router,
    locale: Locale(ref.watch(languageControllerProvider).code),
    supportedLocales: SharedL10n.supportedLocales,
    localizationsDelegates: [
      localizationsDelegate,
      SharedL10n.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    theme: BrandTheme.light,
    darkTheme: BrandTheme.dark,
    themeMode: switch (ref.watch(themeControllerProvider)) {
      ThemePreference.dark => ThemeMode.dark,
      ThemePreference.light => ThemeMode.light,
    },
  );
}
