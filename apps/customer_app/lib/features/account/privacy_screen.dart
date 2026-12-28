import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';

import '../../l10n/customer_l10n.dart';
import '../../widgets/common.dart';

/// Open to guests: the app stores link to it. Must stay true to what the
/// database keeps and deletes (`private.delete_account`, `nightly_cleanup`).
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.privacy,
      maxWidth: 640,
      children: [
        Text(l10n.privacyIntro),
        for (final (title, text) in [
          (l10n.privacyDataTitle, l10n.privacyData),
          (l10n.privacyPublicTitle, l10n.privacyPublic),
          (l10n.privacyDeliveryTitle, l10n.privacyDelivery),
          (l10n.privacyUseTitle, l10n.privacyUse),
          (l10n.privacySharingTitle, l10n.privacySharing),
          (l10n.privacyDeleteTitle, l10n.privacyDelete),
          (l10n.privacyContactTitle, l10n.privacyContact),
        ]) ...[SectionTitle(title), Text(text)],
        const SizedBox(height: Spacing.md),
        const WhatsAppButton(),
      ],
    );
  }
}
