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

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final unread =
        ref
            .watch(notificationsProvider)
            .value
            ?.where((n) => n.readAt == null)
            .length ??
        0;
    final loyalty = ref.watch(loyaltyProvider).value;
    final offers = ref.watch(offersProvider).value ?? const [];
    final featured = ref.watch(featuredProvider).value ?? const [];

    return PageFrame(
      title: l10n.homeTitle,
      onRefresh: () async {
        ref
          ..invalidate(offersProvider)
          ..invalidate(servicesProvider)
          ..invalidate(featuredProvider)
          ..invalidate(loyaltyProvider)
          ..invalidate(notificationsProvider);
        await ref.read(servicesProvider.future);
      },
      actions: [
        IconButton(
          onPressed: () => context.go(Routes.notifications),
          tooltip: unread == 0
              ? l10n.notifications
              : '${l10n.notifications}: ${l10n.unread(unread)}',
          icon: Badge(
            isLabelVisible: unread > 0,
            label: Text('$unread'),
            child: const Icon(Icons.notifications_outlined),
          ),
        ),
      ],
      children: [
        BrandHero(
          title: SharedL10n.of(context).centerName,
          message: l10n.homeMessage,
          actions: [
            FilledButton(
              onPressed: () => context.go(Routes.newBooking()),
              child: Text(l10n.bookNow),
            ),
            OutlinedButton(
              onPressed: () => context.go(Routes.store),
              child: Text(l10n.openStore),
            ),
          ],
        ),
        if (offers.isNotEmpty) ...[
          SectionTitle(l10n.offers),
          ResponsiveGrid(
            minItemWidth: 300,
            children: [for (final offer in offers) _OfferCard(offer)],
          ),
        ],
        if (loyalty != null) ...[
          const SizedBox(height: Spacing.lg),
          LoyaltyCard(status: loyalty, onTap: () => context.go(Routes.loyalty)),
        ],
        SectionTitle(
          l10n.services,
          action: TextButton(
            onPressed: () => context.go(Routes.services),
            child: Text(l10n.seeAll),
          ),
        ),
        AsyncView(
          value: ref.watch(servicesProvider),
          onRetry: () => ref.invalidate(servicesProvider),
          builder: (services) => services.isEmpty
              ? Text(l10n.servicesEmptyMessage)
              : ResponsiveGrid(
                  minItemWidth: 160,
                  children: [
                    for (final service in services.take(6))
                      ServiceCard(service),
                  ],
                ),
        ),
        if (featured.isNotEmpty) ...[
          SectionTitle(
            l10n.featured,
            action: TextButton(
              onPressed: () => context.go(Routes.store),
              child: Text(l10n.seeAll),
            ),
          ),
          ResponsiveGrid(
            minItemWidth: 160,
            children: [
              for (final product in featured.take(6)) ProductCard(product),
            ],
          ),
        ],
        const _VisitUs(),
      ],
    );
  }
}

class _OfferCard extends StatelessWidget {
  const _OfferCard(this.offer);

  final Offer offer;

  @override
  Widget build(BuildContext context) {
    final target = switch (offer) {
      Offer(:final productId?) => Routes.product(productId),
      Offer(:final serviceId?) => Routes.service(serviceId),
      _ => null,
    };
    return Card(
      child: InkWell(
        onTap: target == null ? null : () => context.go(target),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: CatalogPicture(
                path: offer.imagePath,
                icon: Icons.campaign_outlined,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(Spacing.md),
              child: Text(
                context.pick(offer.titleAr, offer.titleEn),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VisitUs extends ConsumerWidget {
  const _VisitUs();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final centre = ref.watch(centreProvider).value;
    if (centre == null) return const SizedBox.shrink();
    final hasPlace = centre.latitude != null && centre.longitude != null;
    if (centre.addressAr == null && !hasPlace && centre.whatsappPhone == null) {
      return const SizedBox.shrink();
    }
    final l10n = CustomerL10n.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l10n.visitUs),
        PaddedCard(
          children: [
            if (centre.addressAr case final address?)
              Text(context.pick(address, centre.addressEn)),
            const SizedBox(height: Spacing.sm),
            Wrap(
              spacing: Spacing.sm,
              runSpacing: Spacing.sm,
              children: [
                if (hasPlace)
                  OutlinedButton.icon(
                    onPressed: () => openLink(
                      context,
                      ref,
                      Uri.https('www.google.com', '/maps/search/', {
                        'api': '1',
                        'query': '${centre.latitude},${centre.longitude}',
                      }),
                    ),
                    icon: const Icon(Icons.map_outlined),
                    label: Text(l10n.openMap),
                  ),
                const WhatsAppButton(),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
