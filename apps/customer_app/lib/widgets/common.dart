import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../l10n/customer_l10n.dart';
import '../routes.dart';

/// Shows [child] to signed-in customers, and a way to sign in to others.
class AccountOnly extends ConsumerWidget {
  const AccountOnly({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(userIdProvider) != null) return child;
    final l10n = CustomerL10n.of(context);
    final here = GoRouterState.of(context).uri.toString();
    return EmptyState(
      icon: Icons.person_outline,
      title: l10n.accountEmptyTitle,
      message: l10n.accountEmptyMessage,
      action: Wrap(
        alignment: WrapAlignment.center,
        spacing: Spacing.sm,
        runSpacing: Spacing.sm,
        children: [
          FilledButton(
            onPressed: () => context.go(Routes.signIn(here)),
            child: Text(SharedL10n.of(context).signIn),
          ),
          OutlinedButton(
            onPressed: () => context.go(Routes.signUp(here)),
            child: Text(l10n.signUp),
          ),
        ],
      ),
    );
  }
}

class NothingHere extends StatelessWidget {
  const NothingHere({super.key});

  @override
  Widget build(BuildContext context) => EmptyState(
    icon: Icons.search_off,
    title: SharedL10n.of(context).notFoundTitle,
    message: CustomerL10n.of(context).notFound,
  );
}

class ServiceCard extends ConsumerWidget {
  const ServiceCard(this.service, {super.key});

  final CarService service;

  @override
  Widget build(BuildContext context, WidgetRef ref) => _PictureCard(
    onTap: () => context.go(Routes.service(service.id)),
    imagePath: service.images.firstOrNull?.storagePath,
    icon: Icons.car_repair_outlined,
    title: context.pick(service.nameAr, service.nameEn),
    price: PriceText(
      service.price,
      oldPrice: service.oldPrice,
      isStarting: service.priceIsStarting,
    ),
    note: SharedL10n.of(context).minutes(service.durationMinutes),
  );
}

String servicePrice(BuildContext context, int price, bool isStarting) =>
    isStarting
    ? CustomerL10n.of(context).priceFrom(context.money(price))
    : context.money(price);

/// Whole percent off, or null without a discount.
int? discountPercent(int price, int? oldPrice) {
  if (oldPrice == null || oldPrice <= price) return null;
  final percent = (oldPrice - price) * 100 ~/ oldPrice;
  return percent == 0 ? null : percent;
}

/// What to pay, with the price before the discount crossed out.
class PriceText extends StatelessWidget {
  const PriceText(
    this.price, {
    this.oldPrice,
    this.isStarting = false,
    this.style,
    super.key,
  });

  final int price;
  final int? oldPrice;
  final bool isStarting;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final theme = Theme.of(context);
    final percent = discountPercent(price, oldPrice);
    final now = Text(
      servicePrice(context, price, isStarting),
      style: style ?? theme.textTheme.titleSmall,
    );
    if (percent == null) return now;
    final before = context.money(oldPrice!);
    return Wrap(
      spacing: Spacing.sm,
      runSpacing: Spacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        now,
        Text(
          before,
          semanticsLabel: l10n.wasPrice(before),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            decoration: TextDecoration.lineThrough,
          ),
        ),
        DiscountBadge(percent),
      ],
    );
  }
}

class DiscountBadge extends StatelessWidget {
  const DiscountBadge(this.percent, {super.key});

  final int percent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: Radii.control,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Spacing.sm),
        child: Text(
          CustomerL10n.of(context).discount(percent),
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard(this.product, {super.key});

  final Product product;

  @override
  Widget build(BuildContext context) => _PictureCard(
    onTap: () => context.go(Routes.product(product.id)),
    imagePath: product.images.firstOrNull?.storagePath,
    icon: Icons.sell_outlined,
    title: context.pick(product.nameAr, product.nameEn),
    price: PriceText(product.price, oldPrice: product.oldPrice),
  );
}

class _PictureCard extends ConsumerWidget {
  const _PictureCard({
    required this.onTap,
    required this.imagePath,
    required this.icon,
    required this.title,
    required this.price,
    this.note,
  });

  final VoidCallback onTap;
  final String? imagePath;
  final IconData icon;
  final String title;
  final Widget price;
  final String? note;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 128,
              child: CatalogPicture(path: imagePath, icon: icon),
            ),
            Padding(
              padding: const EdgeInsets.all(Spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Spacing.xs,
                children: [
                  Text(title, style: theme.textTheme.titleMedium),
                  price,
                  if (note case final note?)
                    Text(
                      note,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CatalogPicture extends ConsumerWidget {
  const CatalogPicture({
    required this.path,
    required this.icon,
    this.fit = BoxFit.cover,
    this.semanticLabel,
    super.key,
  });

  final String? path;
  final IconData icon;
  final BoxFit fit;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) => BrandImage(
    url: path == null
        ? null
        : ref.watch(catalogRepositoryProvider).imageUrl(path!),
    icon: icon,
    fit: fit,
    semanticLabel: semanticLabel,
  );
}

/// Pictures to swipe through, with arrows for mouse users.
class Gallery extends StatefulWidget {
  const Gallery({required this.images, required this.icon, super.key});

  final List<CatalogImage> images;
  final IconData icon;

  @override
  State<Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<Gallery> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final images = widget.images;
    final localizations = MaterialLocalizations.of(context);
    return ClipRRect(
      borderRadius: Radii.card,
      child: SizedBox(
        height: 300,
        child: images.length < 2
            ? CatalogPicture(
                path: images.firstOrNull?.storagePath,
                icon: widget.icon,
                fit: BoxFit.contain,
              )
            : GestureDetector(
                onHorizontalDragEnd: (details) {
                  final forward =
                      (details.primaryVelocity ?? 0) < 0 ==
                      (Directionality.of(context) == TextDirection.ltr);
                  _move(forward ? 1 : -1);
                },
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CatalogPicture(
                      key: ValueKey(_index),
                      path: images[_index].storagePath,
                      icon: widget.icon,
                      fit: BoxFit.contain,
                    ),
                    PositionedDirectional(
                      start: 0,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: IconButton.filledTonal(
                          onPressed: () => _move(-1),
                          tooltip: localizations.previousPageTooltip,
                          icon: const Icon(Icons.chevron_left),
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      end: 0,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: IconButton.filledTonal(
                          onPressed: () => _move(1),
                          tooltip: localizations.nextPageTooltip,
                          icon: const Icon(Icons.chevron_right),
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      bottom: Spacing.sm,
                      start: 0,
                      end: 0,
                      child: Text(
                        '${_index + 1} / ${images.length}',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.ltr,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  void _move(int by) =>
      setState(() => _index = (_index + by) % widget.images.length);
}

/// Card of nine places; every stamp is a paid oil change.
class LoyaltyCard extends StatelessWidget {
  const LoyaltyCard({required this.status, this.onTap, super.key});

  final LoyaltyStatus status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final done = status.punches.clamp(0, status.target);
    return Theme(
      data: BrandTheme.dark,
      child: Builder(
        builder: (context) {
          final text = Theme.of(context).textTheme;
          return Material(
            color: BrandColors.navy800,
            shape: const RoundedRectangleBorder(
              borderRadius: Radii.card,
              side: BorderSide(color: BrandColors.navy600),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(Spacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.md,
                  children: [
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      spacing: Spacing.md,
                      children: [
                        Text(l10n.loyalty, style: text.titleLarge),
                        Text(
                          l10n.loyaltyProgress(done, status.target),
                          style: text.titleMedium,
                        ),
                      ],
                    ),
                    ExcludeSemantics(
                      child: Wrap(
                        spacing: Spacing.sm,
                        runSpacing: Spacing.sm,
                        children: [
                          for (var i = 0; i < status.target; i++)
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: i < done ? BrandColors.amber : null,
                                border: Border.all(
                                  color: i < done
                                      ? BrandColors.amber
                                      : BrandColors.navy400,
                                ),
                              ),
                              child: i < done
                                  ? const Icon(
                                      Icons.oil_barrel,
                                      size: 20,
                                      color: BrandColors.black,
                                    )
                                  : null,
                            ),
                        ],
                      ),
                    ),
                    Text(
                      status.availableRewards > 0
                          ? l10n.rewardsReady(status.availableRewards)
                          : l10n.loyaltyRemaining(status.remaining),
                      style: text.bodyLarge?.copyWith(
                        color: status.availableRewards > 0
                            ? BrandColors.amber
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Opens a WhatsApp chat with the centre. Hidden until its number is set.
class WhatsAppButton extends ConsumerWidget {
  const WhatsAppButton({this.message, super.key});

  final String? message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final phone = ref.watch(centreProvider).value?.whatsappPhone;
    if (phone == null) return const SizedBox.shrink();
    return OutlinedButton.icon(
      onPressed: () => openLink(context, ref, whatsAppLink(phone, message)),
      icon: const Icon(Icons.chat_outlined),
      label: Text(CustomerL10n.of(context).contactWhatsApp),
    );
  }
}

Future<void> openLink(BuildContext context, WidgetRef ref, Uri uri) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = SharedL10n.of(context).cannotOpen;
  if (!await ref.read(deviceServicesProvider).open(uri)) {
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}
