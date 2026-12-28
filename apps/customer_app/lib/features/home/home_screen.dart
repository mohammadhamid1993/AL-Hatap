import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../install/install_prompt.dart';
import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import '../reviews/review_card.dart';
import 'offer_slides.dart';
import 'oil_card.dart';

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
    final offers = ref.watch(offersProvider).value ?? const [];
    final featured = ref.watch(featuredProvider).value ?? const [];

    return PageFrame(
      title: l10n.homeTitle,
      subtitle: SharedL10n.of(context).centerName,
      hero: const _Welcome(),
      onRefresh: () async {
        ref
          ..invalidate(offersProvider)
          ..invalidate(servicesProvider)
          ..invalidate(featuredProvider)
          ..invalidate(loyaltyProvider)
          ..invalidate(oilRemindersProvider)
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
        const OpeningSuggestion(),
        const _Categories(),
        const ReviewReminder(),
        if (offers.isNotEmpty) ...[
          SectionTitle(l10n.offers),
          OfferSlides(offers),
        ],
        const OilBoard(),
        const _LoyaltyBoard(),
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

/// The picture that opens the app, with the first thing to do on it.
class _Welcome extends StatelessWidget {
  const _Welcome();

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return Theme(
      data: BrandTheme.dark,
      child: Builder(
        builder: (context) {
          final text = Theme.of(context).textTheme;
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'images/hero.webp',
                // The words stay clear of what is drawn.
                matchTextDirection: true,
                fit: BoxFit.cover,
                excludeFromSemantics: true,
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: AlignmentDirectional.centerStart,
                    end: AlignmentDirectional.centerEnd,
                    colors: [Color(0xF20B1A2D), Color(0x330B1A2D)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  Spacing.lg,
                  Spacing.md,
                  Spacing.lg,
                  Spacing.xl,
                ),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  // Large text shrinks to the picture. The same words head
                  // the pages the button leads to.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 260),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: Spacing.sm,
                        children: [
                          Text(
                            l10n.heroTitle,
                            style: text.headlineMedium?.copyWith(
                              color: BrandColors.amber,
                            ),
                          ),
                          Text(l10n.heroMessage, style: text.bodyLarge),
                          FilledButton.icon(
                            onPressed: () => context.go(Routes.newBooking()),
                            icon: const Icon(Icons.event_available),
                            label: Text(l10n.bookNow),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The kinds of service, each with a picture of its first one.
class _Categories extends ConsumerWidget {
  const _Categories();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(serviceCategoriesProvider).value ?? const [];
    final services = ref.watch(servicesProvider).value ?? const [];
    final shown = [
      for (final category in categories)
        if (services.where((s) => s.categoryId == category.id).firstOrNull
            case final first?)
          (category, first.images.firstOrNull?.storagePath),
    ];
    if (shown.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: Spacing.md),
      child: ResponsiveGrid(
        minItemWidth: 130,
        children: [
          for (final (category, picture) in shown)
            Card(
              child: InkWell(
                onTap: () => context.go(Routes.serviceCategory(category.id)),
                child: Column(
                  children: [
                    AspectRatio(
                      aspectRatio: 1.6,
                      child: CatalogPicture(
                        path: picture,
                        icon: Icons.car_repair_outlined,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(Spacing.sm),
                      child: Text(
                        context.pick(category.nameAr, category.nameEn),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The loyalty card, or what it is for whoever has nothing on it yet.
class _LoyaltyBoard extends ConsumerWidget {
  const _LoyaltyBoard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final guest = ref.watch(userIdProvider) == null;
    final target = ref.watch(centreProvider).value?.loyaltyRequiredCount;
    final status = guest
        ? (target == null ? null : LoyaltyStatus(punches: 0, target: target))
        : ref.watch(loyaltyProvider).value;
    if (status == null) return const SizedBox.shrink();
    final isNew = status.punches == 0 && status.rewards.isEmpty;
    return Padding(
      padding: const EdgeInsets.only(top: Spacing.lg),
      child: LoyaltyCard(
        status: status,
        onTap: guest ? null : () => context.go(Routes.loyalty),
        footer: !isNew
            ? null
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Spacing.sm,
                children: [
                  Text(l10n.loyaltyRule(status.target)),
                  Text(guest ? l10n.loyaltyJoin : l10n.loyaltyStart),
                  FilledButton(
                    onPressed: () => context.go(
                      guest ? Routes.signUp(Routes.home) : Routes.loyalty,
                    ),
                    child: Text(guest ? l10n.signUp : l10n.linkVisits),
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
