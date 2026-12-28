import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'providers.dart';

/// Someone's picture, or the first letter of their name.
class Avatar extends ConsumerWidget {
  const Avatar({
    required this.name,
    required this.path,
    this.radius = 20,
    super.key,
  });

  final String? name;
  final String? path;
  final double radius;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final letter = Text(
      (name ?? '').trim().characters.firstOrNull ?? '',
      textScaler: TextScaler.noScaling,
      style: Theme.of(context).textTheme.titleMedium
          ?.copyWith(color: BrandColors.black, fontSize: radius * 0.8),
    );
    return ExcludeSemantics(
      child: ClipOval(
        child: ColoredBox(
          color: BrandColors.amber,
          child: SizedBox.square(
            dimension: radius * 2,
            child: path == null
                ? Center(child: letter)
                : Image.network(
                    ref.watch(catalogRepositoryProvider).avatarUrl(path!),
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Center(child: letter),
                  ),
          ),
        ),
      ),
    );
  }
}
