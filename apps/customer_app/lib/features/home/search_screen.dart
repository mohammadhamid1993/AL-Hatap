import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../state.dart';
import '../../widgets/common.dart';

/// One field for services and products together.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  Timer? _typing;
  String _text = '';

  @override
  void dispose() {
    _typing?.cancel();
    super.dispose();
  }

  void _onChanged(String text) {
    _typing?.cancel();
    _typing = Timer(const Duration(milliseconds: 400), () {
      if (mounted) setState(() => _text = text.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: SharedL10n.of(context).search,
      children: [
        TextField(
          autofocus: true,
          onChanged: _onChanged,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: l10n.searchAll,
            prefixIcon: const Icon(Icons.search),
          ),
        ),
        if (_text.isNotEmpty) _Results(_text),
      ],
    );
  }
}

class _Results extends ConsumerWidget {
  const _Results(this.text);

  final String text;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final wanted = _plain(text);
    final services = [
      for (final service in ref.watch(servicesProvider).value ?? <CarService>[])
        if (_plain('${service.nameAr} ${service.nameEn ?? ''}')
            .contains(wanted))
          service,
    ];
    final products = productListProvider(ProductQuery(text: text));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (services.isNotEmpty) ...[
          SectionTitle(l10n.services),
          ResponsiveGrid(
            minItemWidth: 160,
            children: [for (final service in services) ServiceCard(service)],
          ),
        ],
        AsyncView(
          value: ref.watch(products),
          onRetry: () => ref.invalidate(products),
          skeleton: SkeletonShape.cards,
          builder: (page) => page.items.isEmpty
              ? services.isEmpty
                    ? EmptyState(
                        icon: Icons.search_off,
                        title: text,
                        message: l10n.searchNothing,
                      )
                    : const SizedBox.shrink()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SectionTitle(l10n.products),
                    ResponsiveGrid(
                      minItemWidth: 160,
                      children: [
                        for (final product in page.items) ProductCard(product),
                      ],
                    ),
                    if (page.hasMore)
                      Padding(
                        padding: const EdgeInsets.only(top: Spacing.lg),
                        child: ActionButton(
                          label: SharedL10n.of(context).loadMore,
                          style: ActionStyle.outlined,
                          onPressed: () =>
                              ref.read(products.notifier).loadMore(),
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}

/// Without the differences people do not type.
String _plain(String text) => text
    .toLowerCase()
    .replaceAll(RegExp('[أإآ]'), 'ا')
    .replaceAll('ة', 'ه')
    .replaceAll('ى', 'ي')
    .replaceAll(RegExp('[\u064B-\u0652]'), '');
