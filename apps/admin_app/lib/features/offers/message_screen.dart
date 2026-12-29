import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';

/// Writes a notification to one customer or to many.
class MessageScreen extends ConsumerStatefulWidget {
  const MessageScreen({this.customerId, super.key});

  /// Null for many.
  final String? customerId;

  @override
  ConsumerState<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends ConsumerState<MessageScreen> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _body = TextEditingController();
  final _requestId = RequestId();
  bool _offersOnly = false;

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_form.currentState!.validate()) return;
    final l10n = AdminL10n.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final title = _title.text.trim();
    final body = _body.text.trim();
    final to = widget.customerId;
    if (to == null &&
        !await confirm(
          context,
          title: title,
          message: _offersOnly ? l10n.sendOffersConfirm : l10n.sendAllConfirm,
          action: l10n.send,
        )) {
      return;
    }
    final count = await ref
        .read(operationsRepositoryProvider)
        .sendMessage(
          requestId: _requestId.forContent([title, body, to, _offersOnly]),
          title: title,
          body: body,
          profileId: to,
          offersOnly: _offersOnly,
        );
    ref.invalidate(sentNotificationsProvider);
    messenger.showSnackBar(SnackBar(content: Text(l10n.messageSent(count))));
    if (mounted) {
      context.goInstead(
        to == null ? Routes.sentNotifications : Routes.customer(to),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final to = widget.customerId;
    String? twoLetters(String? text) => (text ?? '').trim().length < 2
        ? SharedL10n.of(context).fieldRequired
        : null;
    return PageFrame(
      title: l10n.sendMessage,
      maxWidth: 640,
      children: [
        UnsavedForm(
          formKey: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.md,
            children: [
              if (to != null)
                InfoRow(
                  label: l10n.messageTo,
                  value: ref.watch(customerProvider(to)).value?.fullName ?? '…',
                )
              else
                Wrap(
                  spacing: Spacing.sm,
                  runSpacing: Spacing.sm,
                  children: [
                    for (final (offersOnly, label) in [
                      (false, l10n.toEveryone),
                      (true, l10n.toOfferReaders),
                    ])
                      ChoiceChip(
                        label: Text(label),
                        selected: offersOnly == _offersOnly,
                        onSelected: (_) =>
                            setState(() => _offersOnly = offersOnly),
                      ),
                  ],
                ),
              AppTextField(
                controller: _title,
                label: l10n.messageTitle,
                required: true,
                maxLength: 80,
                validator: twoLetters,
              ),
              AppTextField(
                controller: _body,
                label: l10n.messageBody,
                required: true,
                maxLength: 500,
                maxLines: 4,
                validator: twoLetters,
              ),
              Text(
                l10n.messageHelp,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              ActionButton(
                label: l10n.send,
                icon: Icons.send_outlined,
                onPressed: _send,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
