import 'package:barcode/barcode.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import 'idle_lock.dart';

/// Lets only administrators who passed both steps reach [child]. This is for
/// their convenience: the server refuses everyone else anyway.
class AccessGate extends ConsumerWidget {
  const AccessGate({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(accessProvider);
    if (access.value == AdminAccess.granted && !access.isReloading) {
      // Kept running on every page, so saved changes go out once possible.
      ref.listen(outboxProvider, (_, _) {});
      return child;
    }
    return Scaffold(
      body: PageFrame(
        title: AdminL10n.of(context).appTitle,
        maxWidth: 440,
        children: [
          const Center(child: BrandLogo()),
          const SizedBox(height: Spacing.lg),
          if (ref.watch(userIdProvider) == null)
            const _SignIn()
          else ...[
            AsyncView(
              value: access,
              onRetry: () => ref.invalidate(accessProvider),
              builder: (access) => switch (access) {
                AdminAccess.needsCode => const _EnterCode(),
                AdminAccess.needsEnrolment => const _Enrol(),
                AdminAccess.denied => EmptyState(
                  icon: Icons.lock_outline,
                  title: AdminL10n.of(context).deniedTitle,
                  message: AdminL10n.of(context).deniedMessage,
                ),
                _ => const SizedBox.shrink(),
              },
            ),
            const SizedBox(height: Spacing.lg),
            ActionButton(
              label: SharedL10n.of(context).signOut,
              style: ActionStyle.text,
              onPressed: () => ref.read(authRepositoryProvider).signOut(),
            ),
          ],
          const SizedBox(height: Spacing.lg),
          const SettingsPanel(),
        ],
      ),
    );
  }
}

class _SignIn extends ConsumerStatefulWidget {
  const _SignIn();

  @override
  ConsumerState<_SignIn> createState() => _SignInState();
}

class _SignInState extends ConsumerState<_SignIn> {
  final _form = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _password = TextEditingController();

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
  }

  @override
  Widget build(BuildContext context) => Form(
    key: _form,
    child: AutofillGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          PhoneField(controller: _phone),
          PasswordField(
            controller: _password,
            onSubmitted: () => runAction(context, _submit),
          ),
          ActionButton(
            label: SharedL10n.of(context).signIn,
            onPressed: _submit,
          ),
        ],
      ),
    ),
  );
}

class _EnterCode extends StatelessWidget {
  const _EnterCode();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: Spacing.md,
    children: [Text(AdminL10n.of(context).codePrompt), const CodeForm()],
  );
}

class CodeForm extends ConsumerStatefulWidget {
  const CodeForm({this.factorId, super.key});

  final String? factorId;

  @override
  ConsumerState<CodeForm> createState() => _CodeFormState();
}

class _CodeFormState extends ConsumerState<CodeForm> {
  final _form = GlobalKey<FormState>();
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    await ref
        .read(adminAuthRepositoryProvider)
        .verify(westernDigits(_code.text), factorId: widget.factorId);
    ref.read(idleLockProvider.notifier).open();
    ref.invalidate(accessProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          AppTextField(
            controller: _code,
            label: l10n.authenticatorCode,
            required: true,
            ltr: true,
            maxLength: 6,
            keyboardType: TextInputType.number,
            validator: (code) => code.length == 6 ? null : l10n.sixDigits,
          ),
          ActionButton(label: l10n.confirm, onPressed: _submit),
        ],
      ),
    );
  }
}

class _Enrol extends ConsumerStatefulWidget {
  const _Enrol();

  @override
  ConsumerState<_Enrol> createState() => _EnrolState();
}

class _EnrolState extends ConsumerState<_Enrol> {
  Enrolment? _enrolment;

  Future<void> _start() async {
    final enrolment = await ref.read(adminAuthRepositoryProvider).enrol();
    if (mounted) setState(() => _enrolment = enrolment);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final enrolment = _enrolment;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        if (enrolment == null) ...[
          Text(l10n.enrolIntro),
          ActionButton(label: l10n.enrolStart, onPressed: _start),
        ] else ...[
          Text(l10n.enrolQr),
          Center(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(Spacing.md),
              child: CustomPaint(
                size: const Size.square(208),
                painter: _QrPainter(enrolment.uri),
              ),
            ),
          ),
          Text(l10n.enrolByHand),
          SelectableText(
            enrolment.secret,
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.center,
          ),
          CodeForm(factorId: enrolment.factorId),
        ],
      ],
    );
  }
}

class _QrPainter extends CustomPainter {
  const _QrPainter(this.data);

  final String data;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = BrandColors.black
      ..isAntiAlias = false;
    for (final element in Barcode.qrCode().make(
      data,
      width: size.width,
      height: size.height,
    )) {
      if (element is BarcodeBar && element.black) {
        canvas.drawRect(
          Rect.fromLTWH(
            element.left,
            element.top,
            element.width,
            element.height,
          ),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter old) => old.data != data;
}
