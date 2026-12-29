import 'dart:async';
import 'dart:ui';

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
import '../../widgets/countdown.dart';

/// The current offers, moving on by themselves until someone pauses them.
class OfferSlides extends StatefulWidget {
  const OfferSlides(this.offers, {super.key});

  final List<Offer> offers;

  @override
  State<OfferSlides> createState() => _OfferSlidesState();
}

class _OfferSlidesState extends State<OfferSlides> {
  static const _stay = Duration(seconds: 5);

  final _pages = PageController();
  Timer? _timer;
  int _index = 0;
  bool? _playing;
  bool _hovered = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _playing ??= !MediaQuery.disableAnimationsOf(context);
    _restart();
  }

  @override
  void didUpdateWidget(OfferSlides old) {
    super.didUpdateWidget(old);
    if (_index >= widget.offers.length) {
      _index = 0;
      if (_pages.hasClients) _pages.jumpToPage(0);
    }
    _restart();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pages.dispose();
    super.dispose();
  }

  void _restart() {
    _timer?.cancel();
    if (!(_playing ?? false) || widget.offers.length < 2) return;
    _timer = Timer(_stay, () {
      // Not while it is being read, dragged or behind another page.
      final idle =
          !_hovered &&
          TickerMode.valuesOf(context).enabled &&
          _pages.hasClients &&
          !_pages.position.isScrollingNotifier.value;
      if (idle) _go(_index + 1);
      // Also after a turn that somebody pulled back.
      _restart();
    });
  }

  void _go(int index) {
    final target = index % widget.offers.length;
    if (MediaQuery.disableAnimationsOf(context)) {
      _pages.jumpToPage(target);
    } else {
      _pages.animateToPage(
        target,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final colors = Theme.of(context).colorScheme;
    final offers = widget.offers;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final wide = width >= 700;
        final height = wide
            ? 280.0
            : width * 9 / 16 + _Slide.textHeight(context);
        return Column(
          children: [
            MouseRegion(
              onEnter: (_) => _hovered = true,
              onExit: (_) => _hovered = false,
              child: SizedBox(
                height: height,
                child: ScrollConfiguration(
                  behavior: ScrollConfiguration.of(context).copyWith(
                    scrollbars: false,
                    dragDevices: PointerDeviceKind.values.toSet(),
                  ),
                  child: PageView.builder(
                    controller: _pages,
                    // Loads the next picture before it is needed.
                    allowImplicitScrolling: true,
                    itemCount: offers.length,
                    onPageChanged: (index) {
                      setState(() => _index = index);
                      _restart();
                    },
                    itemBuilder: (_, index) =>
                        _Slide(offers[index], wide: wide),
                  ),
                ),
              ),
            ),
            if (offers.length > 1)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () => _go(_index - 1),
                    tooltip: l10n.previousSlide,
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Flexible(
                    child: ExcludeSemantics(
                      child: Wrap(
                        spacing: Spacing.xs,
                        children: [
                          for (var i = 0; i < offers.length; i++)
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: i == _index ? 24 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: i == _index
                                    ? colors.secondary
                                    : colors.outlineVariant,
                                borderRadius: Radii.control,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _go(_index + 1),
                    tooltip: l10n.nextSlide,
                    icon: const Icon(Icons.chevron_right),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() => _playing = !_playing!);
                      _restart();
                    },
                    tooltip: _playing! ? l10n.pauseSlides : l10n.playSlides,
                    icon: Icon(_playing! ? Icons.pause : Icons.play_arrow),
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}

class _Slide extends ConsumerWidget {
  const _Slide(this.offer, {required this.wide});

  final Offer offer;
  final bool wide;

  /// Two lines of title and one of price, at the person's text size.
  static double textHeight(BuildContext context) {
    final text = Theme.of(context).textTheme;
    double line(TextStyle style) =>
        MediaQuery.textScalerOf(context).scale(style.fontSize!) *
        (style.height ?? 1.5);
    return line(text.titleMedium!) * 2 +
        line(text.titleSmall!) +
        line(text.labelMedium!) +
        Spacing.xs +
        Spacing.md * 2 +
        Spacing.xs +
        Spacing.sm;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => Theme(
    data: BrandTheme.dark,
    child: Builder(builder: (context) => _build(context, ref)),
  );

  Widget _build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final (target, price, oldPrice, isStarting, ends) = switch (offer) {
      Offer(:final productId?) => () {
        final product = ref.watch(productProvider(productId)).value;
        return (
          Routes.product(productId),
          product?.price,
          product?.oldPrice,
          false,
          product?.discountEndsAt,
        );
      }(),
      Offer(:final serviceId?) => () {
        final service = ref
            .watch(servicesProvider)
            .value
            ?.where((s) => s.id == serviceId)
            .firstOrNull;
        return (
          Routes.service(serviceId),
          service?.price,
          service?.oldPrice,
          service?.priceIsStarting ?? false,
          service?.discountEndsAt,
        );
      }(),
      _ => (null, null, null, false, null),
    };
    // Whichever comes first.
    final endsAt = [
      ?offer.endsAt,
      ?ends,
    ].fold<DateTime?>(null, (a, b) => a == null || b.isBefore(a) ? b : a);
    // Fades into the text beside or below it.
    final picture = Stack(
      fit: StackFit.expand,
      children: [
        CatalogPicture(path: offer.imagePath, icon: Icons.campaign_outlined),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: wide
                  ? AlignmentDirectional.centerEnd
                  : Alignment.bottomCenter,
              end: Alignment.center,
              colors: const [BrandColors.steel800, Color(0x001F1D21)],
            ),
          ),
        ),
      ],
    );
    final text = Padding(
      padding: EdgeInsets.all(wide ? Spacing.lg : Spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: Spacing.xs,
        children: [
          Text(
            context.pick(offer.titleAr, offer.titleEn),
            maxLines: wide ? 3 : 2,
            overflow: TextOverflow.ellipsis,
            style: wide
                ? theme.textTheme.headlineSmall
                : theme.textTheme.titleMedium,
          ),
          if (price != null)
            FittedBox(
              fit: BoxFit.scaleDown,
              child: PriceText(
                price,
                oldPrice: oldPrice,
                isStarting: isStarting,
              ),
            ),
          if (endsAt != null) Countdown(endsAt),
        ],
      ),
    );
    return Card(
      color: BrandColors.steel800,
      child: InkWell(
        onTap: target == null ? null : () => context.go(target),
        child: wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 3, child: picture),
                  Expanded(flex: 2, child: text),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AspectRatio(aspectRatio: 16 / 9, child: picture),
                  Expanded(child: text),
                ],
              ),
      ),
    );
  }
}
