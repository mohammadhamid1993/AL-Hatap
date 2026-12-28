import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';

Future<GeoPoint?> pickLocation(BuildContext context, GeoPoint? initial) =>
    showDialog<GeoPoint>(
      context: context,
      builder: (_) => Dialog.fullscreen(child: LocationPicker(initial)),
    );

/// The map moves under a fixed pin, which is easier on a phone than dropping
/// one with a finger over it.
class LocationPicker extends ConsumerStatefulWidget {
  const LocationPicker(this.initial, {super.key});

  final GeoPoint? initial;

  @override
  ConsumerState<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends ConsumerState<LocationPicker> {
  static const _baghdad = GeoPoint(33.3152, 44.3661);

  final _map = MapController();
  late GeoPoint _center = widget.initial ?? _baghdad;
  late bool _moved = widget.initial != null;

  static Widget _attribution(BuildContext context) =>
      const Text('© OpenStreetMap contributors');

  @override
  void dispose() {
    _map.dispose();
    super.dispose();
  }

  Future<void> _goToMe() async {
    final messenger = ScaffoldMessenger.of(context);
    final message = CustomerL10n.of(context).locationUnavailable;
    final here = await ref.read(deviceServicesProvider).currentLocation();
    if (!mounted) return;
    if (here == null) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    _map.move(LatLng(here.latitude, here.longitude), 17);
    setState(() {
      _center = here;
      _moved = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final config = ref.watch(configStatusProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.location)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(Spacing.md),
            child: Text(l10n.mapHint),
          ),
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                FlutterMap(
                  mapController: _map,
                  options: MapOptions(
                    initialCenter: LatLng(_center.latitude, _center.longitude),
                    initialZoom: _moved ? 17 : 12,
                    minZoom: 5,
                    maxZoom: 19,
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                    ),
                    onPositionChanged: (camera, byUser) {
                      _center = GeoPoint(
                        camera.center.latitude,
                        camera.center.longitude,
                      );
                      if (byUser && !_moved) setState(() => _moved = true);
                    },
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: config is ConfigReady
                          ? config.config.mapTileUrl
                          : AppConfig.defaultMapTileUrl,
                      userAgentPackageName: 'com.alhatap.customer',
                    ),
                    const SimpleAttributionLayer(builder: _attribution),
                  ],
                ),
                const IgnorePointer(
                  child: Padding(
                    // The tip of the pin marks the centre.
                    padding: EdgeInsets.only(bottom: 48),
                    child: Icon(
                      Icons.location_pin,
                      size: 48,
                      color: BrandColors.carbon,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(Spacing.md),
              child: Wrap(
                spacing: Spacing.sm,
                runSpacing: Spacing.sm,
                alignment: WrapAlignment.center,
                children: [
                  FilledButton(
                    onPressed: _moved
                        ? () => Navigator.pop(context, _center)
                        : null,
                    child: Text(l10n.useThisLocation),
                  ),
                  ActionButton(
                    label: l10n.myLocation,
                    icon: Icons.my_location,
                    style: ActionStyle.outlined,
                    onPressed: _goToMe,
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
