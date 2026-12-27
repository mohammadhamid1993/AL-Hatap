import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../widgets/common.dart';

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

class ServiceScreen extends ConsumerWidget {
  const ServiceScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final services = ref.watch(servicesProvider);
    final service = services.value?.where((s) => s.id == id).firstOrNull;
    return PageFrame(
      title: service == null
          ? l10n.services
          : context.pick(service.nameAr, service.nameEn),
      maxWidth: 720,
      children: [
        AsyncView(
          value: services,
          onRetry: () => ref.invalidate(servicesProvider),
          builder: (_) {
            if (service == null) return const NothingHere();
            final description = context.pick(
              service.descriptionAr,
              service.descriptionEn,
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Spacing.md,
              children: [
                if (service.images.isNotEmpty)
                  Gallery(
                    images: service.images,
                    icon: Icons.car_repair_outlined,
                  ),
                PaddedCard(
                  children: [
                    Text(
                      servicePrice(
                        context,
                        service.price,
                        service.priceIsStarting,
                      ),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    InfoRow(
                      label: l10n.duration,
                      value: SharedL10n.of(context)
                          .minutes(service.durationMinutes),
                    ),
                  ],
                ),
                if (description.isNotEmpty) Text(description),
                if (service.isBookable)
                  FilledButton(
                    onPressed: () => context.go(Routes.newBooking(service.id)),
                    child: Text(l10n.bookNow),
                  )
                else ...[
                  Text(l10n.notBookable),
                  const WhatsAppButton(),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}
