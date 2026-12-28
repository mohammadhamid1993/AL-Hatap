import 'package:flutter/widgets.dart';

/// The centre's logo. The name is written in it, so screen readers get [label]
/// where no title nearby says the same.
class BrandLogo extends StatelessWidget {
  const BrandLogo({this.width = 220, this.label, super.key}) : _file = 'logo';

  /// Only the hexagon with the letters, for small places.
  const BrandLogo.emblem({this.width = 48, this.label, super.key})
    : _file = 'emblem';

  final double width;
  final String? label;
  final String _file;

  @override
  Widget build(BuildContext context) => Image.asset(
    'packages/design_system/images/$_file.webp',
    width: width,
    cacheWidth: (width * MediaQuery.devicePixelRatioOf(context)).ceil(),
    semanticLabel: label,
    excludeFromSemantics: label == null,
    filterQuality: FilterQuality.medium,
  );
}
