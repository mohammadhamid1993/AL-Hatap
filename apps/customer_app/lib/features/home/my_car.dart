import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import '../vehicles/vehicle_form.dart';
import 'oil_card.dart';

/// The person's cars across the top of the home page, one at a time, or an
/// invitation to add the first one.
class CarStage extends ConsumerWidget {
  const CarStage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final guest = ref.watch(userIdProvider) == null;
    final cars = ref.watch(vehiclesProvider);
    final shown = ref.watch(shownCarProvider);
    final l10n = CustomerL10n.of(context);
    // The picture is dark in both themes.
    return Theme(
      data: BrandTheme.dark,
      child: shown != null
          ? _Cars(cars: cars.requireValue, shown: shown)
          : _Scene(
              picture: Image.asset(
                'images/hero.webp',
                fit: BoxFit.cover,
                excludeFromSemantics: true,
              ),
              // Says nothing until it is known whether they have a car.
              children: guest || (cars.value?.isEmpty ?? false)
                  ? [
                      _Tag(l10n.carHello),
                      _Name(l10n.carNoneTitle),
                      Text(l10n.carNoneMessage, maxLines: 2),
                    ]
                  : const [],
            ),
    );
  }
}

class _Cars extends ConsumerStatefulWidget {
  const _Cars({required this.cars, required this.shown});

  final List<Vehicle> cars;
  final Vehicle shown;

  @override
  ConsumerState<_Cars> createState() => _CarsState();
}

class _CarsState extends ConsumerState<_Cars> {
  late final _pages = PageController(initialPage: _index);

  int get _index => widget.cars.indexWhere((car) => car.id == widget.shown.id);

  @override
  void didUpdateWidget(_Cars old) {
    super.didUpdateWidget(old);
    if (widget.shown.id == old.shown.id &&
        widget.cars.length == old.cars.length) {
      return;
    }
    // Once the new number of pages is laid out.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_pages.hasClients) return;
      final target = _index;
      if (_pages.page?.round() == target) return;
      if (MediaQuery.disableAnimationsOf(context) ||
          !TickerMode.valuesOf(context).enabled) {
        _pages.jumpToPage(target);
      } else {
        _pages.animateToPage(
          target,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SideScroll(
    child: NotificationListener<ScrollEndNotification>(
      // Not on the way past others to the one that was picked.
      onNotification: (_) {
        final page = _pages.page?.round();
        if (page != null && page < widget.cars.length) {
          ref.read(chosenCarProvider.notifier).choose(widget.cars[page].id);
        }
        return false;
      },
      child: PageView(
        controller: _pages,
        children: [
          for (final (index, car) in widget.cars.indexed)
            _Car(car, index: index, count: widget.cars.length),
        ],
      ),
    ),
  );
}

class _Car extends StatelessWidget {
  const _Car(this.car, {required this.index, required this.count});

  final Vehicle car;
  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    void open() => context.go(Routes.vehicle(car.id));
    return GestureDetector(
      onTap: open,
      child: _Scene(
        picture: car.imagePath == null
            ? const _NoPhoto()
            : VehiclePhoto(car.imagePath),
        children: [
          _Name(car.title(context)),
          Wrap(
            spacing: Spacing.sm,
            runSpacing: Spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              PlateBadge(car.plateNumber),
              if (count > 1) ...[
                OutlinedButton.icon(
                  onPressed: () => showCars(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: BrandColors.gold,
                    backgroundColor: BrandColors.carbon.withValues(alpha: 0.7),
                    side: const BorderSide(color: BrandColors.gold),
                    padding: const EdgeInsets.symmetric(
                      horizontal: Spacing.sm + 4,
                    ),
                    minimumSize: const Size(0, 36),
                    tapTargetSize: MaterialTapTargetSize.padded,
                  ),
                  icon: const Icon(Icons.swap_horiz, size: 18),
                  label: Text(l10n.carSwitch),
                ),
                // Beyond a few they say little.
                if (count <= 4) _Marks(index: index, count: count),
              ] else if (car.imagePath == null)
                TextButton.icon(
                  onPressed: open,
                  icon: const Icon(Icons.add_a_photo_outlined, size: 18),
                  label: Text(l10n.carAddPhoto),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A picture that darkens towards [children] at its foot.
class _Scene extends StatelessWidget {
  const _Scene({required this.picture, required this.children});

  final Widget picture;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      picture,
      if (children.isNotEmpty)
        const IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(0, -0.1),
                end: Alignment(0, 0.8),
                colors: [Color(0x00141315), Color(0xF2141315)],
              ),
            ),
          ),
        ),
      Positioned(
        left: Spacing.md,
        right: Spacing.md,
        // Clear of the slanted lines.
        bottom: 66,
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: DefaultTextStyle.merge(
            style: const TextStyle(color: Colors.white),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Spacing.xs,
              children: children,
            ),
          ),
        ),
      ),
    ],
  );
}

class _Name extends StatelessWidget {
  const _Name(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Text(
      text,
      style: Theme.of(context).textTheme.headlineSmall
          ?.copyWith(color: Colors.white),
    ),
  );
}

class _Tag extends StatelessWidget {
  const _Tag(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: BrandColors.carbon.withValues(alpha: 0.75),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: Spacing.sm),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelLarge
            ?.copyWith(color: BrandColors.gold),
      ),
    ),
  );
}

class _NoPhoto extends StatelessWidget {
  const _NoPhoto();

  @override
  Widget build(BuildContext context) => const DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [BrandColors.steel600, BrandColors.steel800],
      ),
    ),
    child: Align(
      alignment: Alignment(0, -0.25),
      child: Icon(
        Icons.directions_car_outlined,
        size: 120,
        color: BrandColors.steel400,
      ),
    ),
  );
}

/// Which of the cars this is.
class _Marks extends StatelessWidget {
  const _Marks({required this.index, required this.count});

  final int index;
  final int count;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          Container(
            width: i == index ? 26 : 16,
            height: 6,
            decoration: ShapeDecoration(
              color: i == index ? BrandColors.gold : BrandColors.steel400,
              shape: const SlantedBorder(),
            ),
          ),
      ],
    ),
  );
}

/// The number as it looks on the car.
class PlateBadge extends StatelessWidget {
  const PlateBadge(this.number, {super.key});

  final String number;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelLarge;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: ClipRRect(
          borderRadius: Radii.control,
          child: ColoredBox(
            color: BrandColors.mist,
            child: IntrinsicHeight(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Spacing.sm,
                      vertical: 3,
                    ),
                    child: Text(
                      number,
                      style: style?.copyWith(color: BrandColors.black),
                    ),
                  ),
                  ColoredBox(
                    color: BrandColors.red,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Center(
                        child: Text(
                          CustomerL10n.of(context).carPlateCountry,
                          style: style?.copyWith(
                            color: Colors.white,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

OilReminder? _oilOf(WidgetRef ref, Vehicle car) => ref
    .watch(oilRemindersProvider)
    .value
    ?.where((reminder) => reminder.vehicleId == car.id)
    .firstOrNull;

/// What matters about the car above, or the way to add the first one.
class CarFacts extends ConsumerWidget {
  const CarFacts({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final car = ref.watch(shownCarProvider);
    if (car == null) {
      final none =
          ref.watch(userIdProvider) == null ||
          (ref.watch(vehiclesProvider).value?.isEmpty ?? false);
      return !none
          ? const SizedBox.shrink()
          : FilledButton.icon(
              onPressed: () => context.go(Routes.newVehicle),
              icon: const Icon(Icons.directions_car_outlined),
              label: Text(l10n.carAddMine),
            );
    }
    final records = ref.watch(serviceRecordsProvider(car.id));
    final last = records.value?.firstOrNull;
    final oil = _oilOf(ref, car);
    final left = oil?.daysLeft(baghdadToday()) ?? 0;
    final late = oil != null && oil.isEnabled && left < 0;
    // Until it is known, or when it cannot be.
    final unknown = records.isLoading ? '…' : '—';
    final facts = [
      _Fact(
        icon: Icons.history,
        label: l10n.carLastVisit,
        value: !records.hasValue
            ? unknown
            : last == null
            ? l10n.carNoVisit
            : context.formatPastDay(last.performedAt),
        onTap: () => context.go(Routes.vehicle(car.id)),
      ),
      _Fact(
        icon: Icons.opacity,
        label: l10n.carNextOil,
        value: oil == null
            ? l10n.carNoOil
            : !oil.isEnabled
            ? l10n.oilOff
            : late
            ? l10n.oilDaysLate(-left)
            : l10n.oilDaysLeft(left),
        isLate: late,
        onTap: oil == null ? null : () => editOilReminder(context, oil),
      ),
      _Fact(
        icon: Icons.receipt_long_outlined,
        label: l10n.carHistory,
        value: records.hasValue
            ? l10n.carServices(records.requireValue.length)
            : unknown,
        onTap: () => context.go(Routes.vehicleHistory(car.id)),
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final fits =
            constraints.maxWidth >=
            MediaQuery.textScalerOf(context).scale(94) * 3 + Spacing.sm * 2;
        return fits
            ? IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.sm,
                  children: [for (final fact in facts) Expanded(child: fact)],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Spacing.sm,
                children: facts,
              );
      },
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.isLate = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  final bool isLate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final warning = isLate ? StatusColors.of(context).warning : null;
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(Spacing.sm + 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: warning ?? theme.colorScheme.primary),
              const SizedBox(height: Spacing.xs),
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                value,
                style: theme.textTheme.titleSmall?.copyWith(color: warning),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The oil change once it is near, and the parts that fit the car above.
class CarFits extends ConsumerWidget {
  const CarFits({super.key});

  static const _soon = 14;
  static const _most = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final car = ref.watch(shownCarProvider);
    if (car == null) return const SizedBox.shrink();
    final l10n = CustomerL10n.of(context);
    final oil = _oilOf(ref, car);
    final left = oil?.daysLeft(baghdadToday()) ?? _soon + 1;
    // The same services the reminder counts from.
    final due = oil == null || !oil.isEnabled || left > _soon
        ? null
        : ref
              .watch(servicesProvider)
              .value
              ?.where((s) => s.countsForLoyalty && s.isBookable)
              .firstOrNull;
    // Cars typed by hand cannot be matched with parts.
    final products = car.makeId == null
        ? const <Product>[]
        : ref
                  .watch(productListProvider(ProductQuery(vehicle: car)))
                  .value
                  ?.items ??
              const [];
    final items = [
      if (due != null)
        ServiceCard(due, note: left < 0 ? l10n.carOilLate : l10n.carOilSoon),
      // Those made for it before those for every car.
      for (final forAll in [false, true])
        for (final product in products)
          if (product.isInStock && product.fitsAllVehicles == forAll)
            ProductCard(product),
    ];
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          l10n.carFits,
          action: TextButton(
            onPressed: () => context.go(Routes.store),
            child: Text(l10n.seeAll),
          ),
        ),
        ResponsiveGrid(minItemWidth: 160, children: items.take(_most).toList()),
      ],
    );
  }
}

/// All the cars, to pick the one the app is about.
Future<void> showCars(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  useRootNavigator: true,
  useSafeArea: true,
  isScrollControlled: true,
  showDragHandle: true,
  constraints: const BoxConstraints(maxWidth: 560),
  shape: const Border(top: BorderSide(color: BrandColors.gold, width: 3)),
  // The page behind goes on: the sheet lies outside it.
  builder: (_) => _CarList(onOpen: (location) => context.go(location)),
);

class _CarList extends ConsumerWidget {
  const _CarList({required this.onOpen});

  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final cars = ref.watch(vehiclesProvider).value ?? const [];
    final shown = ref.watch(shownCarProvider)?.id;
    void open(String location) {
      Navigator.pop(context);
      onOpen(location);
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(Spacing.md, 0, Spacing.md, Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          Text(
            l10n.carMine(cars.length),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          for (final car in cars)
            _Choice(
              car,
              isShown: car.id == shown,
              onTap: () {
                ref.read(chosenCarProvider.notifier).choose(car.id);
                Navigator.pop(context);
              },
            ),
          OutlinedButton.icon(
            onPressed: () => open(Routes.newVehicle),
            icon: const Icon(Icons.add),
            label: Text(l10n.carAddOther),
          ),
          if (shown != null)
            FilledButton.icon(
              onPressed: () => open(Routes.bookAgain(const [], shown)),
              icon: const Icon(Icons.event_available),
              label: Text(l10n.carBookThis),
            ),
        ],
      ),
    );
  }
}

class _Choice extends ConsumerWidget {
  const _Choice(this.car, {required this.isShown, required this.onTap});

  final Vehicle car;
  final bool isShown;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final oil = _oilOf(ref, car);
    final left = oil?.daysLeft(baghdadToday()) ?? 0;
    return Semantics(
      selected: isShown,
      button: true,
      child: Card(
        shape: isShown
            ? Border.all(color: BrandColors.gold, width: 2)
            : theme.cardTheme.shape,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(Spacing.sm),
            child: Row(
              spacing: Spacing.sm,
              children: [
                ClipRRect(
                  borderRadius: Radii.control,
                  child: SizedBox(
                    width: 100,
                    height: 78,
                    child: VehiclePhoto(car.imagePath),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: Spacing.xs,
                    children: [
                      Text(
                        car.title(context),
                        style: theme.textTheme.titleMedium,
                      ),
                      if (oil != null && oil.isEnabled)
                        Text(
                          '${l10n.carNextOil}: ${left < 0 ? l10n.oilDaysLate(-left) : l10n.oilDaysLeft(left)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: left < 0
                                ? StatusColors.of(context).warning
                                : colors.onSurfaceVariant,
                          ),
                        ),
                      if (car.imagePath == null)
                        Text(
                          l10n.carNoPhoto,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      PlateBadge(car.plateNumber),
                    ],
                  ),
                ),
                Icon(
                  isShown ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: isShown ? colors.primary : colors.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
