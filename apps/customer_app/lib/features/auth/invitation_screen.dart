import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import 'auth_screens.dart';

/// Opened from the link the centre sends to someone it registered. Choosing a
/// password is all that is left to do.
class InvitationScreen extends ConsumerWidget {
  const InvitationScreen({required this.code, super.key});

  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final invitation = ref.watch(invitationProvider(code));
    if (invitation case AsyncValue(:final value?)) {
      return _Form(code: code, invitation: value);
    }
    return PageFrame(
      title: l10n.invitedTitle,
      maxWidth: 440,
      children: [
        if (invitation.hasValue && !invitation.isLoading)
          EmptyState(
            icon: Icons.link_off,
            title: l10n.inviteCode,
            message: l10n.invitedInvalid,
            action: Wrap(
              spacing: Spacing.sm,
              runSpacing: Spacing.sm,
              alignment: WrapAlignment.center,
              children: [
                FilledButton(
                  onPressed: () => context.goInstead(Routes.signIn()),
                  child: Text(SharedL10n.of(context).signIn),
                ),
                const WhatsAppButton(),
              ],
            ),
          )
        else
          AsyncView(
            value: invitation,
            onRetry: () => ref.invalidate(invitationProvider(code)),
            skeleton: SkeletonShape.lines,
            // Never reached: whoever has one is shown the form.
            builder: (_) => const SizedBox.shrink(),
          ),
      ],
    );
  }
}

class _Form extends ConsumerStatefulWidget {
  const _Form({required this.code, required this.invitation});

  final String code;
  final Invitation invitation;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.invitation.name);
  final _password = TextEditingController();
  final _button = GlobalKey<ActionButtonState>();

  @override
  void dispose() {
    _name.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    // Already signed in when only the last step failed, or on this phone.
    if (ref.read(userIdProvider) == null) {
      if (!_form.currentState!.validate()) return;
      final auth = ref.read(authRepositoryProvider);
      final phone = widget.invitation.phone;
      final captcha = await ref.read(captchaProvider)(context);
      if (widget.invitation.hasAccount) {
        await auth.signIn(phone, _password.text, captcha: captcha);
      } else {
        await auth.signUp(
          name: _name.text,
          phone: phone,
          password: _password.text,
          captcha: captcha,
        );
      }
      TextInput.finishAutofillContext();
    }
    final problem = await ref
        .read(customerRepositoryProvider)
        .redeemInvitation(widget.code);
    if (problem != null) throw RejectedFailure(problem);
    linkedHistory.forEach(ref.invalidate);
    if (mounted) context.goInstead(Routes.account);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final shared = SharedL10n.of(context);
    final signedIn = ref.watch(userIdProvider) != null;
    final hasAccount = widget.invitation.hasAccount;
    return AuthPage(
      title: l10n.invitedTitle,
      formKey: _form,
      children: [
        Text(
          hasAccount && !signedIn
              ? l10n.invitedSignIn
              : l10n.invitedMessage(widget.invitation.name),
          textAlign: TextAlign.center,
        ),
        if (!signedIn) ...[
          InputDecorator(
            decoration: InputDecoration(
              labelText: shared.phone,
              prefixIcon: const Icon(Icons.phone_outlined),
            ),
            child: Text(
              localIraqiPhone(widget.invitation.phone),
              textDirection: TextDirection.ltr,
            ),
          ),
          if (!hasAccount) NameField(controller: _name),
          PasswordField(
            controller: _password,
            isNew: !hasAccount,
            onSubmitted: () => _button.currentState?.run(),
          ),
        ],
        ActionButton(key: _button, label: l10n.invitedOpen, onPressed: _open),
        if (!signedIn && hasAccount)
          TextButton(
            onPressed: () => context.go(Routes.resetPassword),
            child: Text(l10n.forgotPassword),
          ),
        if (!signedIn && !hasAccount)
          TextButton(
            onPressed: () => context.go(Routes.privacy),
            child: Text(l10n.signUpPrivacy, textAlign: TextAlign.center),
          ),
      ],
    );
  }
}
