import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../widgets/common.dart';

/// The link with which a customer opens the account made for them, ready to
/// send on WhatsApp.
Future<void> showInvitation(
  BuildContext context,
  WidgetRef ref, {
  required IssuedCode code,
  required String name,
}) {
  final l10n = AdminL10n.of(context);
  final link = invitationLink(code.code);
  return showIssuedCode(
    context,
    ref,
    code: code,
    shown: link,
    title: l10n.invitation,
    message: l10n.invitationMessage(name, link),
  );
}
