import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../l10n/customer_l10n.dart';
import '../routes.dart';
import '../sound/sounds.dart';
import '../state.dart';
import 'countdown.dart';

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
  const ServiceCard(this.service, {this.note, super.key});

  final CarService service;

  /// Instead of how long it takes.
  final String? note;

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
    endsAt: service.discountEndsAt,
    note: note ?? SharedL10n.of(context).minutes(service.durationMinutes),
    corner: LikeButton.service(service.id),
    likes: service.likesCount,
    comments: service.commentsCount,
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
      style: (style ?? theme.textTheme.titleSmall)?.copyWith(
        color: theme.colorScheme.primary,
      ),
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
      decoration: ShapeDecoration(
        color: theme.colorScheme.secondary,
        shape: const SlantedBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Spacing.sm + 4),
        child: Text(
          CustomerL10n.of(context).discount(percent),
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSecondary,
          ),
        ),
      ),
    );
  }
}

class ProductCard extends ConsumerWidget {
  const ProductCard(this.product, {super.key});

  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) => _PictureCard(
    onTap: () => context.go(Routes.product(product.id)),
    imagePath: product.images.firstOrNull?.storagePath,
    icon: Icons.sell_outlined,
    title: context.pick(product.nameAr, product.nameEn),
    price: PriceText(product.price, oldPrice: product.oldPrice),
    endsAt: product.discountEndsAt,
    note:
        !product.fitsAllVehicles &&
            (ref.watch(vehiclesProvider).value ?? const []).any(product.fitsCar)
        ? CustomerL10n.of(context).fitsBadge
        : null,
    corner: LikeButton.product(product.id),
    likes: product.likesCount,
    comments: product.commentsCount,
  );
}

class _PictureCard extends ConsumerWidget {
  const _PictureCard({
    required this.onTap,
    required this.imagePath,
    required this.icon,
    required this.title,
    required this.price,
    this.endsAt,
    this.note,
    this.corner,
    required this.likes,
    required this.comments,
  });

  final VoidCallback onTap;
  final String? imagePath;
  final IconData icon;
  final String title;
  final Widget price;
  final DateTime? endsAt;
  final String? note;

  /// Lies over the picture.
  final Widget? corner;
  final int likes;
  final int comments;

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
              height: 140,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CatalogPicture(path: imagePath, icon: icon),
                  if (corner case final corner?)
                    PositionedDirectional(top: 4, end: 4, child: corner),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(Spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Spacing.xs,
                children: [
                  Text(title, style: theme.textTheme.titleMedium),
                  price,
                  if (endsAt case final endsAt?) Countdown(endsAt),
                  if (note case final note?)
                    Text(
                      note,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  Reactions(likes: likes, comments: comments),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A few facts side by side, on leaning tiles.
class FactStrip extends StatelessWidget {
  const FactStrip(this.facts, {super.key});

  final List<(IconData, String)> facts;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (icon, label) in facts)
            Expanded(
              child: DecoratedBox(
                decoration: ShapeDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  shape: const SlantedBorder(),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: Spacing.sm,
                    horizontal: Spacing.md,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: Spacing.xs,
                    children: [
                      Icon(icon, color: theme.colorScheme.primary),
                      Text(
                        label,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// How many liked something, and how many wrote about it.
class Reactions extends StatelessWidget {
  const Reactions({required this.likes, required this.comments, super.key});

  final int likes;
  final int comments;

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    Widget count(IconData icon, int number, String label) => Semantics(
      label: label,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: Spacing.xs,
        children: [
          Icon(icon, size: 18, color: color),
          Text(
            '$number',
            style: theme.textTheme.labelMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
    return Wrap(
      spacing: Spacing.md,
      children: [
        count(Icons.favorite, likes, l10n.likes(likes)),
        count(Icons.chat_bubble, comments, l10n.commentsCount(comments)),
      ],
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

/// A small square picture at the start of a row.
class Thumbnail extends StatelessWidget {
  const Thumbnail(this.path, {required this.icon, this.size = 76, super.key});

  final String? path;
  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: Radii.control,
    child: SizedBox.square(
      dimension: size,
      child: CatalogPicture(path: path, icon: icon),
    ),
  );
}

/// Pictures to swipe through, with arrows for mouse users. Fills its parent.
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
    return SizedBox.expand(
      child: ColoredBox(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: images.length < 2
            ? CatalogPicture(
                path: images.firstOrNull?.storagePath,
                icon: widget.icon,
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
                      top: Spacing.sm,
                      end: Spacing.sm,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: BrandColors.carbon.withValues(alpha: 0.75),
                          borderRadius: Radii.control,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Spacing.sm,
                          ),
                          child: Text(
                            '${_index + 1} / ${images.length}',
                            textDirection: TextDirection.ltr,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(color: Colors.white),
                          ),
                        ),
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

/// A gauge that moves with every paid oil change, up to the free one.
class LoyaltyCard extends StatelessWidget {
  const LoyaltyCard({
    required this.status,
    this.large = false,
    this.onTap,
    this.footer,
    super.key,
  });

  final LoyaltyStatus status;

  /// Fills the card with the gauge instead of putting it beside the text.
  final bool large;
  final VoidCallback? onTap;

  /// Below the gauge.
  final Widget? footer;

  @override
  Widget build(BuildContext context) => Theme(
    data: BrandTheme.dark,
    child: Builder(builder: _build),
  );

  Widget _build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final text = Theme.of(context).textTheme;
    final ready = status.availableRewards > 0;
    final gauge = Gauge(
      // A free change waits: the needle stays on it.
      value: ready ? status.target : status.punches.clamp(0, status.target),
      target: status.target,
    );
    final align = large ? TextAlign.center : TextAlign.start;
    final words = Column(
      crossAxisAlignment: large
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (!large) Text(l10n.loyalty, style: text.titleMedium),
        Text(
          l10n.loyaltyProgress(
            status.punches.clamp(0, status.target),
            status.target,
          ),
          textAlign: align,
          style: (large ? text.headlineMedium : text.titleLarge)?.copyWith(
            color: BrandColors.gold,
          ),
        ),
        Text(
          ready
              ? l10n.rewardsReady(status.availableRewards)
              : l10n.loyaltyRemaining(status.remaining),
          textAlign: align,
          style: text.bodyLarge?.copyWith(
            color: ready ? BrandColors.gold : null,
          ),
        ),
      ],
    );
    return Card(
      color: BrandColors.steel800,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(Spacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.md,
            children: [
              if (large) ...[
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: gauge,
                  ),
                ),
                words,
              ] else
                Row(
                  spacing: Spacing.md,
                  children: [
                    SizedBox(width: 124, child: gauge),
                    Expanded(child: words),
                  ],
                ),
              ?footer,
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens the way to the centre. Hidden until its place is set.
class DirectionsButton extends ConsumerWidget {
  const DirectionsButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final centre = ref.watch(centreProvider).value;
    if (centre?.latitude == null || centre?.longitude == null) {
      return const SizedBox.shrink();
    }
    return OutlinedButton.icon(
      onPressed: () => openLink(
        context,
        ref,
        Uri.https('www.google.com', '/maps/dir/', {
          'api': '1',
          'destination': '${centre!.latitude},${centre.longitude}',
        }),
      ),
      icon: const Icon(Icons.directions_outlined),
      label: Text(CustomerL10n.of(context).directions),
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

/// Likes a product or service. Liked products are also kept in a list. Guests
/// are asked to sign in.
class LikeButton extends ConsumerWidget {
  const LikeButton.product(this.id, {super.key}) : _isProduct = true;
  const LikeButton.service(this.id, {super.key}) : _isProduct = false;

  final String id;
  final bool _isProduct;

  void _toggle(BuildContext context, WidgetRef ref) {
    if (ref.read(userIdProvider) == null) {
      context.go(
        Routes.signIn(_isProduct ? Routes.product(id) : Routes.service(id)),
      );
      return;
    }
    // This button is gone once the list of liked products leaves it out.
    final container = ProviderScope.containerOf(context, listen: false);
    final likes = _isProduct ? favoritesProvider : likedServicesProvider;
    if (!(ref.read(likes).value?.contains(id) ?? false)) {
      ref.read(soundsProvider.notifier).play(AppSound.like);
    }
    runAction(context, () async {
      if (_isProduct) {
        await container.read(favoritesProvider.notifier).toggle(id);
      } else {
        await container.read(likedServicesProvider.notifier).toggle(id);
      }
      // The number of likes comes from the server.
      liveTables[_isProduct ? 'products' : 'services']!.forEach(
        container.invalidate,
      );
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final liked = _isProduct
        ? ref.watch(favoritesProvider)
        : ref.watch(likedServicesProvider);
    final saved = liked.value?.contains(id) ?? false;
    return IconButton(
      onPressed: () => _toggle(context, ref),
      tooltip: saved ? l10n.favoriteRemove : l10n.favoriteAdd,
      isSelected: saved,
      style: IconButton.styleFrom(
        backgroundColor: BrandColors.carbon.withValues(alpha: 0.8),
        shape: const HexagonBorder(),
        fixedSize: const Size(44, 48),
        minimumSize: const Size(44, 48),
      ),
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 380),
        switchInCurve: Curves.easeOutBack,
        switchOutCurve: const Threshold(1),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Icon(
          saved ? Icons.favorite : Icons.favorite_border,
          key: ValueKey(saved),
          color: saved ? BrandColors.gold : Colors.white,
        ),
      ),
    );
  }
}
