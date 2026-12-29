import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../install/install_prompt.dart';
import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../shell/customer_shell.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import '../account/about_screen.dart';
import '../bookings/booking_actions.dart';
import '../reviews/review_card.dart';
import 'my_car.dart';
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
      title: SharedL10n.of(context).centerName,
      showsEmblem: true,
      returnToTop: ref.watch(homeTopProvider),
      hero: const CarStage(),
      // Room for the name and the plate under the car.
      heroAspectRatio: 1,
      onRefresh: () async {
        ref
          ..invalidate(offersProvider)
          ..invalidate(servicesProvider)
          ..invalidate(featuredProvider)
          ..invalidate(loyaltyProvider)
          ..invalidate(oilRemindersProvider)
          ..invalidate(bookingsProvider)
          ..invalidate(vehiclesProvider)
          ..invalidate(serviceRecordsProvider)
          ..invalidate(productListProvider)
          ..invalidate(notificationsProvider);
        await ref.read(servicesProvider.future);
      },
      actions: [
        IconButton(
          onPressed: () => context.go(Routes.search),
          tooltip: l10n.searchAll,
          icon: const Icon(Icons.search),
        ),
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
        const CarFacts(),
        const OpeningSuggestion(),
        const NextVisit(),
        const CarFits(),
        const _Categories(),
        const _LoyaltyBoard(),
        const ReviewReminder(),
        if (offers.isNotEmpty) ...[
          SectionTitle(l10n.offers),
          OfferSlides(offers),
        ],
        const OilBoard(),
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
          skeleton: SkeletonShape.cards,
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
        const VisitUs(),
      ],
    );
  }
}

/// The kinds of service, each with a picture of its first one, leaning
/// against each other.
class _Categories extends ConsumerWidget {
  const _Categories();

  static const _height = 156.0;
  static const _gap = 5.0;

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(CustomerL10n.of(context).chooseService),
        LayoutBuilder(
          builder: (context, constraints) {
            // Large text needs wider tiles.
            final fits =
                (constraints.maxWidth /
                        MediaQuery.textScalerOf(context).scale(78))
                    .floor()
                    .clamp(1, 6);
            final rows = (shown.length / fits).ceil();
            final columns = (shown.length / rows).ceil();
            return Column(
              spacing: _gap,
              children: [
                for (var row = 0; row < shown.length; row += columns)
                  _row(
                    context,
                    constraints.maxWidth,
                    shown.skip(row).take(columns).toList(),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _row(
    BuildContext context,
    double width,
    List<(ServiceCategory, String?)> items,
  ) {
    final lean = SlantedBorder.leanOf(_height);
    final step = (width - lean + _gap) / items.length;
    return SizedBox(
      height: _height,
      child: Stack(
        children: [
          for (final (index, (category, picture)) in items.indexed)
            PositionedDirectional(
              start: index * step,
              top: 0,
              bottom: 0,
              width: step + lean - _gap,
              child: SlideIn(
                order: index + 1,
                offset: const Offset(70, 0),
                child: PressScale(
                  child: _CategoryTile(
                    category: category,
                    picture: picture,
                    lean: lean,
                    first: index == 0,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.picture,
    required this.lean,
    required this.first,
  });

  final ServiceCategory category;
  final String? picture;
  final double lean;
  final bool first;

  @override
  Widget build(BuildContext context) => Material(
    shape: const SlantedBorder(),
    clipBehavior: Clip.antiAlias,
    child: Stack(
      fit: StackFit.expand,
      children: [
        CatalogPicture(path: picture, icon: Icons.car_repair_outlined),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(0, -0.2),
              end: Alignment(0, 0.75),
              colors: [Color(0x00141315), Color(0xF2141315)],
            ),
          ),
        ),
        Positioned(
          left: 6,
          // The lower edge ends earlier than the upper one.
          right: lean + 2,
          bottom: 12,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              context.pick(category.nameAr, category.nameEn),
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(color: Colors.white),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            height: 4,
            width: double.infinity,
            child: ColoredBox(
              color: first ? BrandColors.gold : BrandColors.red,
            ),
          ),
        ),
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () => context.go(Routes.serviceCategory(category.id)),
          ),
        ),
      ],
    ),
  );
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
