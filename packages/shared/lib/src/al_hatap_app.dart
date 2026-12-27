import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';

import 'theme_controller.dart';

/// Root widget shared by both apps; each supplies its own title and routes.
class AlHatapApp extends ConsumerWidget {
  const AlHatapApp({required this.title, required this.router, super.key});

  final String title;
  final GoRouter router;

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: title,
    debugShowCheckedModeBanner: false,
    routerConfig: router,
    // English is added together with the translations in phase 2.
    locale: const Locale('ar'),
    supportedLocales: const [Locale('ar')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: BrandTheme.light,
    darkTheme: BrandTheme.dark,
    themeMode: switch (ref.watch(themeControllerProvider)) {
      ThemePreference.dark => ThemeMode.dark,
      ThemePreference.light => ThemeMode.light,
    },
  );
}
