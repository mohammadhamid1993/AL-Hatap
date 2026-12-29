import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({this.from, super.key});

  final String? from;

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _form = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _button = GlobalKey<ActionButtonState>();

  @override
  void dispose() {
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final captcha = await ref.read(captchaProvider)(context);
    await ref
        .read(authRepositoryProvider)
        .signIn(_phone.text, _password.text, captcha: captcha);
    TextInput.finishAutofillContext();
    if (mounted) context.goInstead(Routes.afterSignIn(widget.from));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final shared = SharedL10n.of(context);
    return AuthPage(
      title: shared.signIn,
      formKey: _form,
      children: [
        PhoneField(controller: _phone),
        PasswordField(
          controller: _password,
          onSubmitted: () => _button.currentState?.run(),
        ),
        ActionButton(key: _button, label: shared.signIn, onPressed: _submit),
        TextButton(
          onPressed: () => context.goInstead(Routes.signUp(widget.from)),
          child: Text(l10n.noAccount),
        ),
        TextButton(
          onPressed: () => context.go(Routes.resetPassword),
          child: Text(l10n.forgotPassword),
        ),
      ],
    );
  }
}

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({this.from, this.friendCode, super.key});

  final String? from;

  /// Of the friend whose link was opened.
  final String? friendCode;

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  late final _friend = TextEditingController(text: widget.friendCode);
  bool _marketing = false;

  @override
  void dispose() {
    _friend.dispose();
    _name.dispose();
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final captcha = await ref.read(captchaProvider)(context);
    await ref
        .read(authRepositoryProvider)
        .signUp(
          name: _name.text,
          phone: _phone.text,
          password: _password.text,
          captcha: captcha,
        );
    TextInput.finishAutofillContext();
    final friend = _friend.text.trim();
    // The account exists by now, whatever becomes of the rest.
    if (_marketing && mounted) {
      await runAction(
        context,
        () => ref
            .read(customerRepositoryProvider)
            .updateProfile(marketingOptIn: true),
      );
    }
    if (friend.isNotEmpty && mounted) {
      await runAction(context, () async {
        final problem = await ref
            .read(customerRepositoryProvider)
            .useReferralCode(friend);
        if (problem != null) throw RejectedFailure(problem);
      });
    }
    if (mounted) context.goInstead(Routes.afterSignIn(widget.from));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return AuthPage(
      title: l10n.signUp,
      formKey: _form,
      children: [
        NameField(controller: _name),
        PhoneField(controller: _phone),
        PasswordField(controller: _password, isNew: true),
        if (ref.watch(centreProvider).value?.referralAmount != null)
          AppTextField(
            controller: _friend,
            label: l10n.friendCode,
            ltr: true,
            maxLength: 20,
          ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          title: Text(l10n.marketing),
          value: _marketing,
          onChanged: (value) => setState(() => _marketing = value!),
        ),
        ActionButton(label: l10n.signUp, onPressed: _submit),
        TextButton(
          onPressed: () => context.go(Routes.privacy),
          child: Text(l10n.signUpPrivacy, textAlign: TextAlign.center),
        ),
        TextButton(
          onPressed: () => context.goInstead(Routes.signIn(widget.from)),
          child: Text(l10n.haveAccount),
        ),
      ],
    );
  }
}

/// First asks the centre for a code, then sets a new password with it.
class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _form = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _code = TextEditingController();
  final _password = TextEditingController();
  bool _hasCode = false;

  @override
  void dispose() {
    _phone.dispose();
    _code.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _request() async {
    if (!_form.currentState!.validate()) return;
    await ref.read(authRepositoryProvider).requestPasswordReset(_phone.text);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(CustomerL10n.of(context).codeRequested)),
    );
    setState(() => _hasCode = true);
  }

  Future<void> _reset() async {
    if (!_form.currentState!.validate()) return;
    final auth = ref.read(authRepositoryProvider);
    await auth.resetPassword(
      phone: _phone.text,
      code: _code.text,
      password: _password.text,
    );
    if (!mounted) return;
    await auth.signIn(
      _phone.text,
      _password.text,
      captcha: await ref.read(captchaProvider)(context),
    );
    if (mounted) context.goInstead(Routes.account);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return AuthPage(
      title: l10n.forgotPassword,
      formKey: _form,
      children: [
        Text(l10n.resetIntro),
        PhoneField(controller: _phone),
        if (_hasCode) ...[
          AppTextField(
            controller: _code,
            label: l10n.resetCode,
            required: true,
            ltr: true,
            maxLength: 20,
          ),
          PasswordField(
            controller: _password,
            label: l10n.newPassword,
            isNew: true,
          ),
          ActionButton(
            label: l10n.setPassword,
            onPressed: _reset,
            success: l10n.passwordChanged,
          ),
          ActionButton(
            label: l10n.requestCode,
            onPressed: _request,
            style: ActionStyle.text,
          ),
        ] else ...[
          ActionButton(label: l10n.requestCode, onPressed: _request),
          TextButton(
            onPressed: () => setState(() => _hasCode = true),
            child: Text(l10n.haveCode),
          ),
        ],
      ],
    );
  }
}

class NameField extends StatelessWidget {
  const NameField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) => AppTextField(
    controller: controller,
    label: CustomerL10n.of(context).fullName,
    required: true,
    maxLength: 80,
    validator: (value) => value.length < 2
        ? SharedL10n.of(context).serverError('invalid_name')
        : null,
  );
}

class AuthPage extends StatelessWidget {
  const AuthPage({
    required this.title,
    required this.formKey,
    required this.children,
    super.key,
  });

  final String title;
  final GlobalKey<FormState> formKey;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => PageFrame(
    title: title,
    maxWidth: 440,
    children: [
      const Center(child: BrandLogo()),
      const SizedBox(height: Spacing.lg),
      Form(
        key: formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.md,
            children: children,
          ),
        ),
      ),
    ],
  );
}

/// Kept here because the profile page changes it with the same rules.
class ChangePasswordForm extends ConsumerStatefulWidget {
  const ChangePasswordForm({required this.phone, super.key});

  final String phone;

  @override
  ConsumerState<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends ConsumerState<ChangePasswordForm> {
  final _form = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _new = TextEditingController();

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final l10n = CustomerL10n.of(context);
    final captcha = await ref.read(captchaProvider)(context);
    await ref
        .read(authRepositoryProvider)
        .changePassword(
          phone: widget.phone,
          current: _current.text,
          replacement: _new.text,
          captcha: captcha,
        );
    _form.currentState?.reset();
    _current.clear();
    _new.clear();
    messenger.showSnackBar(SnackBar(content: Text(l10n.passwordChanged)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          PasswordField(controller: _current, label: l10n.currentPassword),
          PasswordField(controller: _new, label: l10n.newPassword, isNew: true),
          ActionButton(
            label: l10n.changePassword,
            onPressed: _submit,
            style: ActionStyle.outlined,
          ),
        ],
      ),
    );
  }
}
