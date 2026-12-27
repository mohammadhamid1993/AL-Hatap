import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import '../auth/auth_screens.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => PageFrame(
    title: CustomerL10n.of(context).profile,
    maxWidth: 520,
    children: [
      AccountOnly(
        child: AsyncView(
          value: ref.watch(profileProvider),
          onRetry: () => ref.invalidate(profileProvider),
          builder: (profile) => _Form(profile!),
        ),
      ),
    ],
  );
}

class _Form extends ConsumerStatefulWidget {
  const _Form(this.profile);

  final Profile profile;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.profile.fullName);
  late bool _marketing = widget.profile.marketingOptIn;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final saved = SharedL10n.of(context).saved;
    await ref
        .read(customerRepositoryProvider)
        .updateProfile(fullName: _name.text, marketingOptIn: _marketing);
    ref.invalidate(profileProvider);
    messenger.showSnackBar(SnackBar(content: Text(saved)));
  }

  Future<void> _delete() async {
    final l10n = CustomerL10n.of(context);
    if (!await confirm(
      context,
      title: l10n.deleteAccount,
      message: l10n.deleteAccountMessage,
      action: l10n.deleteAccount,
    )) {
      return;
    }
    await ref.read(authRepositoryProvider).deleteAccount();
    if (mounted) context.go(Routes.account);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        Form(
          key: _form,
          child: NameField(controller: _name),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.marketing),
          value: _marketing,
          onChanged: (value) => setState(() => _marketing = value),
        ),
        ActionButton(label: SharedL10n.of(context).save, onPressed: _save),
        SectionTitle(l10n.changePassword),
        ChangePasswordForm(phone: widget.profile.phone ?? ''),
        const SizedBox(height: Spacing.lg),
        ActionButton(
          label: l10n.deleteAccount,
          style: ActionStyle.destructive,
          onPressed: _delete,
        ),
      ],
    );
  }
}
