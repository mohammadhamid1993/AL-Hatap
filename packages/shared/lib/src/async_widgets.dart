import 'dart:async';

import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/shared_l10n.dart';
import 'formatting.dart';
import 'providers.dart';

/// Shows loaded data, or what went wrong with a way to try again.
///
/// Earlier data stays while the same question is asked again, together with the
/// error if that fails. It goes when the question changes, such as after
/// signing in, because it no longer answers it.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    required this.value,
    required this.onRetry,
    required this.builder,
    this.skeleton = SkeletonShape.rows,
    this.keepsData = false,
    super.key,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T data) builder;

  /// What the page looks like while it loads.
  final SkeletonShape skeleton;

  /// Leaves earlier data on the screen even when the question changes, for lists
  /// that only got shorter.
  final bool keepsData;

  @override
  Widget build(BuildContext context) => switch (value) {
    AsyncValue(isReloading: true, :final hasValue)
        when !(keepsData && hasValue) =>
      _waiting,
    AsyncValue(:final value?, :final error?) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        ErrorNotice(error: error, onRetry: onRetry),
        builder(value),
      ],
    ),
    AsyncValue(:final value?) => builder(value),
    AsyncValue(:final error?, isLoading: false) => ErrorNotice(
      error: error,
      onRetry: onRetry,
    ),
    _ => _waiting,
  };

  Widget get _waiting => Skeleton(shape: skeleton);
}

class ErrorNotice extends StatelessWidget {
  const ErrorNotice({required this.error, required this.onRetry, super.key});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = SharedL10n.of(context);
    return PaddedCard(
      children: [
        Row(
          spacing: Spacing.md,
          children: [
            Icon(
              error is NetworkFailure ? Icons.wifi_off : Icons.error_outline,
              color: Theme.of(context).colorScheme.error,
            ),
            Expanded(child: Text(describeError(l10n, error))),
          ],
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(onPressed: onRetry, child: Text(l10n.retry)),
        ),
      ],
    );
  }
}

/// Runs [action] and tells the user when it fails. Returns whether it worked.
Future<bool> runAction(
  BuildContext context,
  Future<void> Function() action, {
  String? success,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = SharedL10n.of(context);
  void show(String text) => messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
  try {
    await action();
    if (success != null) show(success);
    return true;
  } on Object catch (error, stackTrace) {
    if (error is! AppFailure || error is UnexpectedFailure) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'al_hatap',
        ),
      );
    }
    show(describeError(l10n, error));
    return false;
  }
}

/// A button that ignores further taps until its work is done, and reports
/// failure. [onPressed] null disables it.
class ActionButton extends StatefulWidget {
  const ActionButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.style = ActionStyle.filled,
    this.success,
    super.key,
  });

  final String label;
  final Future<void> Function()? onPressed;
  final IconData? icon;
  final ActionStyle style;

  /// Shown once the work is done.
  final String? success;

  @override
  State<ActionButton> createState() => ActionButtonState();
}

enum ActionStyle { filled, outlined, text, destructive }

class ActionButtonState extends State<ActionButton> {
  bool _busy = false;

  /// Does what a tap does, such as for the keyboard's enter key.
  Future<void> run() async {
    if (_busy || widget.onPressed == null) return;
    setState(() => _busy = true);
    await runAction(context, widget.onPressed!, success: widget.success);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final onPressed = widget.onPressed == null || _busy
        ? null
        : () => unawaited(run());
    final icon = _busy
        ? const SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : widget.icon == null
        ? null
        : Icon(widget.icon);
    final label = Text(widget.label, textAlign: TextAlign.center);
    final error = Theme.of(context).colorScheme.error;
    return switch (widget.style) {
      ActionStyle.filled => FilledButton.icon(
        onPressed: onPressed,
        icon: icon,
        label: label,
      ),
      ActionStyle.outlined => OutlinedButton.icon(
        onPressed: onPressed,
        icon: icon,
        label: label,
      ),
      ActionStyle.text => TextButton.icon(
        onPressed: onPressed,
        icon: icon,
        label: label,
      ),
      ActionStyle.destructive => OutlinedButton.icon(
        onPressed: onPressed,
        icon: icon,
        label: label,
        style: OutlinedButton.styleFrom(
          foregroundColor: error,
          side: BorderSide(color: error),
        ),
      ),
    };
  }
}

/// Asks before something that cannot be undone.
Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(SharedL10n.of(context).cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;

/// Says that the page shows saved data because the server is out of reach.
class OfflineBanner extends ConsumerWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ValueListenableBuilder<bool>(
        valueListenable: ref.watch(offlineCacheProvider).offline,
        builder: (context, offline, _) => offline
            ? Material(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.all(Spacing.sm),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: Spacing.sm,
                      children: [
                        const Icon(Icons.wifi_off, size: 18),
                        Flexible(
                          child: Text(SharedL10n.of(context).offlineNotice),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : const SizedBox(width: double.infinity),
      );
}
