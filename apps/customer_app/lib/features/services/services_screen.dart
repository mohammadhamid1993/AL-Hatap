import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../widgets/comments.dart';
import '../../widgets/common.dart';
import '../../widgets/countdown.dart';

class ServicesScreen extends ConsumerWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final categories = ref.watch(serviceCategoriesProvider).value ?? const [];
    return PageFrame(
      title: l10n.services,
      onRefresh: () async {
        ref.invalidate(serviceCategoriesProvider);
        ref.invalidate(servicesProvider);
        await ref.read(servicesProvider.future);
      },
      children: [
        AsyncView(
          value: ref.watch(servicesProvider),
          onRetry: () => ref.invalidate(servicesProvider),
          skeleton: SkeletonShape.cards,
          builder: (services) => services.isEmpty
              ? EmptyState(
                  icon: Icons.car_repair_outlined,
                  title: l10n.servicesEmptyTitle,
                  message: l10n.servicesEmptyMessage,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final category in categories)
                      if (services
                              .where((s) => s.categoryId == category.id)
                              .toList()
                          case final group when group.isNotEmpty) ...[
                        SectionTitle(
                          context.pick(category.nameAr, category.nameEn),
                        ),
                        ResponsiveGrid(
                          minItemWidth: 160,
                          children: [
                            for (final service in group) ServiceCard(service),
                          ],
                        ),
                      ],
                  ],
                ),
        ),
      ],
    );
  }
}

/// One kind of service, under a picture of it.
class CategoryScreen extends ConsumerWidget {
  const CategoryScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final category = ref
        .watch(serviceCategoriesProvider)
        .value
        ?.where((c) => c.id == id)
        .firstOrNull;
    final services = ref.watch(servicesProvider);
    final group = [
      ...?services.value?.where((service) => service.categoryId == id),
    ];
    return PageFrame(
      title: category == null
          ? l10n.services
          : context.pick(category.nameAr, category.nameEn),
      maxWidth: 720,
      hero: group.isEmpty
          ? null
          : CatalogPicture(
              path: group.first.images.firstOrNull?.storagePath,
              icon: Icons.car_repair_outlined,
            ),
      onRefresh: () => ref.refresh(servicesProvider.future),
      children: [
        AsyncView(
          value: services,
          onRetry: () => ref.invalidate(servicesProvider),
          builder: (_) => group.isEmpty
              ? const NothingHere()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.md,
                  children: [
                    SectionTitle(l10n.ourServices),
                    for (final service in group) _ServiceRow(service),
                  ],
                ),
        ),
      ],
    );
  }
}

class _ServiceRow extends StatelessWidget {
  const _ServiceRow(this.service);

  final CarService service;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PaddedCard(
      onTap: () => context.go(Routes.service(service.id)),
      children: [
        Row(
          spacing: Spacing.md,
          children: [
            Thumbnail(
              service.images.firstOrNull?.storagePath,
              icon: Icons.car_repair_outlined,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Spacing.xs,
                children: [
                  Text(
                    context.pick(service.nameAr, service.nameEn),
                    style: theme.textTheme.titleMedium,
                  ),
                  PriceText(
                    service.price,
                    oldPrice: service.oldPrice,
                    isStarting: service.priceIsStarting,
                  ),
                  if (service.discountEndsAt case final endsAt?)
                    Countdown(endsAt),
                  Reactions(
                    likes: service.likesCount,
                    comments: service.commentsCount,
                  ),
                  Text(
                    SharedL10n.of(context).minutes(service.durationMinutes),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ],
    );
  }
}

class ServiceScreen extends ConsumerWidget {
  const ServiceScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final services = ref.watch(servicesProvider);
    final service = services.value?.where((s) => s.id == id).firstOrNull;
    final theme = Theme.of(context);
    return PageFrame(
      title: service == null
          ? l10n.services
          : context.pick(service.nameAr, service.nameEn),
      maxWidth: 720,
      hero: service == null || service.images.isEmpty
          ? null
          : Stack(
              fit: StackFit.expand,
              children: [
                Gallery(
                  images: service.images,
                  icon: Icons.car_repair_outlined,
                ),
                PositionedDirectional(
                  top: Spacing.sm,
                  start: Spacing.sm,
                  child: LikeButton.service(service.id),
                ),
              ],
            ),
      bottom: service == null || !service.isBookable
          ? null
          : FilledButton.icon(
              onPressed: () => context.go(Routes.newBooking(service.id)),
              icon: const Icon(Icons.event_available),
              label: Text(l10n.bookNow),
            ),
      children: [
        AsyncView(
          value: services,
          onRetry: () => ref.invalidate(servicesProvider),
          builder: (_) {
            if (service == null) return const NothingHere();
            final description = context
                .pick(service.descriptionAr, service.descriptionEn)
                .split('\n')
                .map((line) => line.trim())
                .where((line) => line.isNotEmpty);
            // Lines that start with a dash list what is included.
            final items = [
              for (final line in description)
                if (line.startsWith('-')) line.substring(1).trim(),
            ];
            final text = description.where((line) => !line.startsWith('-'));
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Spacing.md,
              children: [
                Text(
                  context.pick(service.nameAr, service.nameEn),
                  style: theme.textTheme.headlineSmall,
                ),
                PriceText(
                  service.price,
                  oldPrice: service.oldPrice,
                  isStarting: service.priceIsStarting,
                  style: theme.textTheme.headlineSmall,
                ),
                if (service.discountEndsAt case final endsAt?)
                  Countdown(endsAt),
                Reactions(
                  likes: service.likesCount,
                  comments: service.commentsCount,
                ),
                if (text.isNotEmpty) Text(text.join('\n')),
                if (items.isNotEmpty) ...[
                  Text(l10n.includes, style: theme.textTheme.titleLarge),
                  for (final line in items)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Spacing.sm,
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: BrandColors.amber,
                        ),
                        Expanded(child: Text(line)),
                      ],
                    ),
                ],
                PaddedCard(
                  children: [
                    Row(
                      spacing: Spacing.md,
                      children: [
                        const Icon(Icons.schedule, size: 32),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.expectedDuration,
                                style: theme.textTheme.titleMedium,
                              ),
                              Text(
                                SharedL10n.of(context)
                                    .minutes(service.durationMinutes),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                if (!service.isBookable) ...[
                  Text(l10n.notBookable),
                  const WhatsAppButton(),
                ],
                CommentsSection(
                  target: (productId: null, serviceId: service.id),
                  count: service.commentsCount,
                  isOpen: service.commentsOpen,
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
