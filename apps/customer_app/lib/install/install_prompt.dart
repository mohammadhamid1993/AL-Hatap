import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../l10n/customer_l10n.dart';
import '../push/push_controller.dart';
import '../push/push_service.dart';
import 'install_service.dart';

final installServiceProvider = Provider<InstallService>(
  (ref) => DeviceInstallService(),
);

/// Suggests installing the app, or else turning notifications on, shortly
/// after the home page opens. Takes no space itself.
class OpeningSuggestion extends ConsumerStatefulWidget {
  const OpeningSuggestion({super.key});

  /// How long a "later" lasts.
  static const quiet = Duration(days: 1);
  static const installKey = 'suggested.install';
  static const pushKey = 'suggested.push';

  @override
  ConsumerState<OpeningSuggestion> createState() => _OpeningSuggestionState();
}

class _OpeningSuggestionState extends ConsumerState<OpeningSuggestion> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), _suggest);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  bool _isDue(String key) {
    final last = DateTime.tryParse(
      ref.read(keyValueStoreProvider).getString(key) ?? '',
    );
    return last == null ||
        DateTime.now().difference(last) >= OpeningSuggestion.quiet;
  }

  /// False when the person has moved on, so nothing jumps in front of them.
  bool get _isInView =>
      mounted &&
      TickerMode.valuesOf(context).enabled &&
      (ModalRoute.of(context)?.isCurrent ?? false);

  Future<void> _show(String key, Widget sheet) async {
    await ref
        .read(keyValueStoreProvider)
        .setString(key, DateTime.now().toIso8601String());
    if (!mounted) return;
    await showSuggestion(context, sheet);
  }

  Future<void> _suggest() async {
    if (!_isInView) return;
    if (ref.read(installServiceProvider).way != InstallWay.none &&
        _isDue(OpeningSuggestion.installKey)) {
      await _show(OpeningSuggestion.installKey, const InstallSheet());
      return;
    }
    if (!_isDue(OpeningSuggestion.pushKey)) return;
    final status = await ref.read(pushProvider.future);
    if (status == PushStatus.off && _isInView) {
      await _show(OpeningSuggestion.pushKey, const PushSheet());
    }
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

Future<void> showSuggestion(BuildContext context, Widget sheet) =>
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          Spacing.lg,
          0,
          Spacing.lg,
          Spacing.lg,
        ),
        child: sheet,
      ),
    );

class InstallSheet extends ConsumerStatefulWidget {
  const InstallSheet({super.key});

  @override
  ConsumerState<InstallSheet> createState() => _InstallSheetState();
}

class _InstallSheetState extends ConsumerState<InstallSheet> {
  late final _way = ref.read(installServiceProvider).way;

  Future<void> _install() async {
    if (await ref.read(installServiceProvider).install()) {
      // A browser tab cannot tell later that the app is there.
      await ref
          .read(keyValueStoreProvider)
          .setString(
            OpeningSuggestion.installKey,
            DateTime.now().add(const Duration(days: 180)).toIso8601String(),
          );
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final steps = switch (_way) {
      InstallWay.ios => [
        (Icons.ios_share, l10n.installIos1),
        (Icons.add_box_outlined, l10n.installIos2),
        (Icons.notifications_active_outlined, l10n.installIos3),
      ],
      InstallWay.android => [
        (Icons.more_vert, l10n.installAndroid1),
        (Icons.install_mobile, l10n.installAndroid2),
        (Icons.touch_app_outlined, l10n.installAndroid3),
      ],
      InstallWay.inApp => [
        (Icons.info_outline, l10n.installInApp1),
        (Icons.open_in_browser, l10n.installInApp2),
        (Icons.install_mobile, l10n.installInApp3),
      ],
      _ => const <(IconData, String)>[],
    };
    return _Suggestion(
      picture: const BrandLogo.emblem(width: 72),
      title: l10n.installTitle,
      message: l10n.installMessage,
      details: [
        if (steps.isNotEmpty)
          Text(l10n.installHow, style: Theme.of(context).textTheme.titleMedium),
        for (final (index, (icon, text)) in steps.indexed)
          Row(
            spacing: Spacing.md,
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.primary),
              Expanded(child: Text('${index + 1}. $text')),
            ],
          ),
      ],
      action: _way == InstallWay.direct
          ? ActionButton(
              label: l10n.install,
              icon: Icons.install_mobile,
              onPressed: _install,
            )
          : null,
    );
  }
}

class PushSheet extends ConsumerWidget {
  const PushSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    return _Suggestion(
      picture: Icon(
        Icons.notifications_active_outlined,
        size: 56,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: l10n.pushTitle,
      message: l10n.pushOffer,
      action: ActionButton(
        label: l10n.pushEnable,
        onPressed: () async {
          await ref.read(pushProvider.notifier).enable();
          if (context.mounted) Navigator.pop(context);
        },
      ),
    );
  }
}

class _Suggestion extends StatelessWidget {
  const _Suggestion({
    required this.picture,
    required this.title,
    required this.message,
    this.details = const [],
    this.action,
  });

  final Widget picture;
  final String title;
  final String message;
  final List<Widget> details;

  /// Null when reading is all there is to do.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        Center(child: picture),
        Text(
          title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Text(message, textAlign: TextAlign.center),
        ...details,
        ?action,
        if (action == null)
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.gotIt),
          )
        else
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.later),
          ),
      ],
    );
  }
}

/// Always there for whoever said "later", until the app is installed.
class InstallCard extends ConsumerWidget {
  const InstallCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(installServiceProvider).way == InstallWay.none) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.md),
      child: Card(
        child: ListTile(
          leading: const Icon(Icons.install_mobile),
          title: Text(CustomerL10n.of(context).installApp),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => showSuggestion(context, const InstallSheet()),
        ),
      ),
    );
  }
}
