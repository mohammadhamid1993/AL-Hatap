import 'package:design_system/design_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../l10n/admin_l10n.dart';
import '../state.dart';

/// A dialog around a form. [onSave] runs once the fields are valid, and the
/// dialog closes when it succeeds. Returns whether it was saved.
Future<bool> showFormDialog(
  BuildContext context, {
  required String title,
  required List<Widget> Function(BuildContext context, StateSetter setState)
  fields,
  required Future<void> Function() onSave,
  String? action,
}) async {
  final form = GlobalKey<FormState>();
  return await showDialog<bool>(
        context: context,
        // A tap beside it must not lose what was typed.
        barrierDismissible: false,
        builder: (context) => StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: Text(title),
            scrollable: true,
            content: SizedBox(
              width: 440,
              child: Form(
                key: form,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.md,
                  children: [
                    const SizedBox(height: Spacing.xs),
                    ...fields(context, setState),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(SharedL10n.of(context).cancel),
              ),
              ActionButton(
                label: action ?? SharedL10n.of(context).save,
                onPressed: () async {
                  if (!form.currentState!.validate()) return;
                  await onSave();
                  if (context.mounted) Navigator.pop(context, true);
                },
              ),
            ],
          ),
        ),
      ) ??
      false;
}

/// Asks why, then runs [onSubmit] with the answer.
Future<bool> askReason(
  BuildContext context, {
  required String title,
  required Future<void> Function(String reason) onSubmit,
  List<String> suggestions = const [],
}) async {
  final reason = TextEditingController();
  return showFormDialog(
    context,
    title: title,
    action: title,
    fields: (context, _) => [
      AppTextField(
        controller: reason,
        label: AdminL10n.of(context).reason,
        required: true,
        maxLength: 300,
        maxLines: 2,
      ),
      if (suggestions.isNotEmpty)
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            for (final text in suggestions)
              ActionChip(
                label: Text(text),
                onPressed: () => reason.text = text,
              ),
          ],
        ),
    ],
    onSave: () => onSubmit(reason.text.trim()),
  );
}

/// Turns Arabic digits into the ones the server reads and drops the rest.
class DigitsFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = westernDigits(newValue.text).replaceAll(RegExp(r'\D'), '');
    return text == newValue.text
        ? newValue
        : TextEditingValue(
            text: text,
            selection: TextSelection.collapsed(offset: text.length),
          );
  }
}

/// A whole number that is not negative.
class NumberField extends StatelessWidget {
  const NumberField({
    required this.controller,
    required this.label,
    this.min = 0,
    this.max = 1000000000,
    this.required = true,
    this.helper,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final int min;
  final int max;
  final bool required;
  final String? helper;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    keyboardType: TextInputType.number,
    textDirection: TextDirection.ltr,
    inputFormatters: [DigitsFormatter(), LengthLimitingTextInputFormatter(10)],
    decoration: InputDecoration(
      labelText: label,
      helperText: helper,
      helperMaxLines: 3,
    ),
    validator: (text) {
      if ((text ?? '').isEmpty) {
        return required ? SharedL10n.of(context).fieldRequired : null;
      }
      final value = int.parse(text!);
      return value < min || value > max
          ? AdminL10n.of(context).numberBetween('$min', '$max')
          : null;
    },
  );
}

/// The price before a discount: empty, or above the current [price].
class OldPriceField extends StatelessWidget {
  const OldPriceField({
    required this.controller,
    required this.price,
    super.key,
  });

  final TextEditingController controller;
  final TextEditingController price;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: price,
    builder: (context, _) => NumberField(
      controller: controller,
      label: AdminL10n.of(context).oldPrice,
      helper: AdminL10n.of(context).oldPriceHelp,
      required: false,
      min: (int.tryParse(price.text) ?? 0) + 1,
    ),
  );
}

/// The last day of a discount, shown once there is an old price to return to.
class DiscountEndField extends StatelessWidget {
  const DiscountEndField({
    required this.oldPrice,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final TextEditingController oldPrice;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: oldPrice,
    builder: (context, _) => oldPrice.text.isEmpty
        ? const SizedBox.shrink()
        : DateField(
            label: AdminL10n.of(context).discountEnds,
            helper: AdminL10n.of(context).discountEndsHelp,
            value: value,
            first: baghdadToday(),
            clearable: true,
            onChanged: onChanged,
          ),
  );
}

/// The moment after [day] in Baghdad, for what lasts until its end.
DateTime? endOf(DateTime? day) => day == null
    ? null
    : fromBaghdadTime(DateTime(day.year, day.month, day.day + 1));

/// The day that [end], made by [endOf], is the end of.
DateTime? lastDayBefore(DateTime? end) {
  if (end == null) return null;
  final local = baghdadTime(end.subtract(const Duration(seconds: 1)));
  return DateTime(local.year, local.month, local.day);
}

/// The calendar day in Baghdad at [instant].
DateTime dayOf(DateTime instant) {
  final local = baghdadTime(instant);
  return DateTime(local.year, local.month, local.day);
}

class DateField extends StatelessWidget {
  const DateField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.first,
    this.clearable = false,
    this.helper,
    super.key,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final DateTime? first;
  final bool clearable;
  final String? helper;

  @override
  Widget build(BuildContext context) {
    final value = this.value;
    final today = baghdadToday();
    final first = this.first ?? DateTime(2020);
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: value ?? (today.isBefore(first) ? first : today),
          firstDate: first,
          lastDate: DateTime(today.year + 5),
        );
        if (picked != null) onChanged(picked);
      },
      child: InputDecorator(
        isEmpty: value == null,
        decoration: InputDecoration(
          labelText: label,
          helperText: helper,
          helperMaxLines: 3,
          suffixIcon: clearable && value != null
              ? IconButton(
                  onPressed: () => onChanged(null),
                  tooltip: SharedL10n.of(context).delete,
                  icon: const Icon(Icons.close),
                )
              : const Icon(Icons.calendar_today_outlined),
        ),
        child: value == null ? null : Text(context.formatDay(value)),
      ),
    );
  }
}

/// Shows a code that cannot be read again, with a way to send it to its owner.
/// [shown] is what to show in its place, such as a link that holds it.
Future<void> showIssuedCode(
  BuildContext context,
  WidgetRef ref, {
  required IssuedCode code,
  String? shown,
  required String title,
  required String message,
}) => showDialog<void>(
  context: context,
  // A slip outside must not lose it.
  barrierDismissible: false,
  builder: (context) {
    final l10n = AdminL10n.of(context);
    return AlertDialog(
      title: Text(title),
      scrollable: true,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          SelectableText(
            shown ?? code.code,
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.center,
            style: shown == null
                ? Theme.of(context).textTheme.headlineSmall
                : null,
          ),
          Text(l10n.codeSendOnly(localIraqiPhone(code.phone))),
          Text(l10n.validUntil(context.formatDateTime(code.expiresAt))),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(SharedL10n.of(context).close),
        ),
        FilledButton.icon(
          onPressed: () =>
              openLink(context, ref, whatsAppLink(code.phone, message)),
          icon: const Icon(Icons.chat_outlined),
          label: Text(l10n.sendWhatsApp),
        ),
      ],
    );
  },
);

Future<void> openLink(BuildContext context, WidgetRef ref, Uri uri) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = SharedL10n.of(context).cannotOpen;
  if (!await ref.read(deviceServicesProvider).open(uri)) {
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}

class CatalogPicture extends ConsumerWidget {
  const CatalogPicture(this.path, {super.key});

  final String? path;

  @override
  Widget build(BuildContext context, WidgetRef ref) => BrandImage(
    url: path == null || path!.isEmpty
        ? null
        : ref.watch(catalogRepositoryProvider).imageUrl(path!),
    icon: Icons.image_outlined,
  );
}

/// The pictures of a service or product: [CatalogImage]s already saved and
/// [Photo]s to upload. The first one is shown in lists.
class PicturesEditor extends ConsumerWidget {
  const PicturesEditor({
    required this.pictures,
    required this.onChanged,
    super.key,
  });

  static const _max = 8;

  final List<Object> pictures;
  final ValueChanged<List<Object>> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    void change(List<Object> pictures) {
      if (context.mounted) UnsavedForm.changed(context);
      onChanged(pictures);
    }

    return Wrap(
      spacing: Spacing.sm,
      runSpacing: Spacing.sm,
      children: [
        for (final picture in pictures)
          Column(
            children: [
              ClipRRect(
                borderRadius: Radii.control,
                child: SizedBox.square(
                  dimension: 112,
                  child: switch (picture) {
                    final Photo photo => Image.memory(
                      photo.bytes,
                      fit: BoxFit.cover,
                    ),
                    final CatalogImage image => CatalogPicture(
                      image.storagePath,
                    ),
                    _ => null,
                  },
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: picture == pictures.first
                        ? null
                        : () => change([
                            picture,
                            ...pictures.where((p) => p != picture),
                          ]),
                    tooltip: l10n.makeMainPicture,
                    icon: Icon(
                      picture == pictures.first
                          ? Icons.star
                          : Icons.star_outline,
                    ),
                  ),
                  IconButton(
                    onPressed: () =>
                        change(pictures.where((p) => p != picture).toList()),
                    tooltip: SharedL10n.of(context).delete,
                    icon: const Icon(Icons.delete_outline),
                  ),
                ],
              ),
            ],
          ),
        if (pictures.length < _max)
          ActionButton(
            label: l10n.addPicture,
            icon: Icons.add_a_photo_outlined,
            style: ActionStyle.outlined,
            onPressed: () async {
              final photo = await ref.read(deviceServicesProvider).pickPhoto();
              if (photo != null) change([...pictures, photo]);
            },
          ),
      ],
    );
  }
}

/// Runs work that the server refuses with `reward_available` when the customer
/// has a free oil change nobody mentioned, and asks what to do then.
Future<void> withReward(
  BuildContext context, {
  required bool useReward,
  required Future<void> Function({required bool use, required bool ignore})
  send,
}) async {
  try {
    await send(use: useReward, ignore: false);
  } on Object catch (error) {
    if (!isRejection(error, 'reward_available') || !context.mounted) rethrow;
    final l10n = AdminL10n.of(context);
    final use = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.rewardFound),
        content: Text(l10n.rewardFoundMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.rewardKeep),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.rewardUse),
          ),
        ],
      ),
    );
    if (use == null) rethrow;
    await send(use: use, ignore: !use);
  }
}

/// Loads more of a paged list.
class MoreButton<T> extends StatelessWidget {
  const MoreButton({required this.page, required this.onMore, super.key});

  final Paged<T> page;
  final Future<void> Function() onMore;

  @override
  Widget build(BuildContext context) => page.hasMore
      ? Padding(
          padding: const EdgeInsets.only(top: Spacing.md),
          child: ActionButton(
            label: SharedL10n.of(context).loadMore,
            style: ActionStyle.outlined,
            onPressed: onMore,
          ),
        )
      : const SizedBox.shrink();
}

/// Marks something customers do not see.
class HiddenChip extends StatelessWidget {
  const HiddenChip({super.key});

  @override
  Widget build(BuildContext context) => StatusChip(
    label: AdminL10n.of(context).hidden,
    color: Theme.of(context).colorScheme.onSurfaceVariant,
  );
}

class NothingHere extends StatelessWidget {
  const NothingHere({super.key});

  @override
  Widget build(BuildContext context) => EmptyState(
    icon: Icons.search_off,
    title: SharedL10n.of(context).notFoundTitle,
    message: AdminL10n.of(context).notFound,
  );
}

/// A row with a picture, for services and products.
class CatalogTile extends StatelessWidget {
  const CatalogTile({
    required this.onTap,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    this.isHidden = false,
    this.trailing,
    super.key,
  });

  final VoidCallback onTap;
  final String? imagePath;
  final String title;
  final String subtitle;
  final bool isHidden;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => PaddedCard(
    onTap: onTap,
    children: [
      Row(
        spacing: Spacing.md,
        children: [
          ClipRRect(
            borderRadius: Radii.control,
            child: SizedBox.square(
              dimension: 56,
              child: CatalogPicture(imagePath),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Spacing.xs,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                Text(subtitle),
                if (isHidden) const HiddenChip(),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    ],
  );
}

class Toggle extends StatelessWidget {
  const Toggle({
    required this.label,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => SwitchListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(label),
    value: value,
    onChanged: onChanged,
  );
}

String? optionalText(TextEditingController controller) {
  final text = controller.text.trim();
  return text.isEmpty ? null : text;
}

/// What the customer said about a booking or an order, once they did.
class ReviewOf extends ConsumerWidget {
  const ReviewOf({this.bookingId, this.orderId, super.key});

  final String? bookingId;
  final String? orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final review = ref
        .watch(reviewOfProvider((bookingId: bookingId, orderId: orderId)))
        .value;
    if (review == null) return const SizedBox.shrink();
    final l10n = AdminL10n.of(context);
    return PaddedCard(
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: Spacing.md,
          children: [
            Text(
              l10n.customerReview,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Stars(review.rating, label: l10n.ratingOf('${review.rating}')),
          ],
        ),
        if (review.comment case final comment?) Text(comment),
      ],
    );
  }
}

/// Opens the page that writes to customers, begun about what is on this one.
class NotifyButton extends StatelessWidget {
  const NotifyButton(this.location, {super.key});

  final String location;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: () => context.go(location),
    icon: const Icon(Icons.send_outlined),
    label: Text(AdminL10n.of(context).notifyAbout),
  );
}
