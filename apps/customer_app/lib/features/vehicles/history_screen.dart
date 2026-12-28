import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:design_system/design_system.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import 'history_pdf.dart' deferred as document;

/// Everything done to a car, as it looks on paper.
///
/// The pages are drawn by Flutter and placed in the PDF as pictures, because
/// the brand font lacks the joined letter forms that PDF libraries need for
/// Arabic.
class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  static const _perPage = 14;

  final _pages = <GlobalKey>[];

  Future<void> _share() async {
    await document.loadLibrary();
    final pictures = <Uint8List>[];
    for (final page in _pages) {
      final boundary =
          page.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 2.5);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      pictures.add(png!.buffer.asUint8List());
    }
    await ref
        .read(deviceServicesProvider)
        .shareFile(
          'service-record.pdf',
          'application/pdf',
          await document.pagesPdf(pictures),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final records = serviceRecordsProvider(widget.id);
    final vehicle = ref
        .watch(vehiclesProvider)
        .value
        ?.where((v) => v.id == widget.id)
        .firstOrNull;
    return PageFrame(
      title: l10n.historyDocument,
      maxWidth: 640,
      children: [
        AccountOnly(
          child: AsyncView(
            value: ref.watch(records),
            onRetry: () => ref.invalidate(records),
            builder: (records) {
              if (vehicle == null || records.isEmpty) {
                return EmptyState(
                  icon: Icons.history,
                  title: l10n.historyDocument,
                  message: l10n.serviceHistoryEmpty,
                );
              }
              final count = (records.length / _perPage).ceil();
              while (_pages.length < count) {
                _pages.add(GlobalKey());
              }
              _pages.length = count;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Spacing.md,
                children: [
                  ActionButton(
                    label: l10n.historyShare,
                    icon: Icons.picture_as_pdf_outlined,
                    onPressed: _share,
                  ),
                  for (var page = 0; page < count; page++)
                    FittedBox(
                      child: RepaintBoundary(
                        key: _pages[page],
                        child: _Paper(
                          vehicle: vehicle,
                          records: records
                              .skip(page * _perPage)
                              .take(_perPage)
                              .toList(),
                          total: page == count - 1
                              ? records.fold<int>(
                                  0,
                                  (sum, r) => sum + r.amountPaid,
                                )
                              : null,
                          page: '${page + 1} / $count',
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

/// An A4 page. Always light and at normal text size.
class _Paper extends StatelessWidget {
  const _Paper({
    required this.vehicle,
    required this.records,
    required this.total,
    required this.page,
  });

  final Vehicle vehicle;
  final List<ServiceRecord> records;

  /// On the last page.
  final int? total;
  final String page;

  @override
  Widget build(BuildContext context) => MediaQuery.withNoTextScaling(
    child: Theme(
      data: BrandTheme.light,
      child: Builder(
        builder: (context) {
          final l10n = CustomerL10n.of(context);
          final shared = SharedL10n.of(context);
          final text = Theme.of(context).textTheme;
          return Material(
            color: Colors.white,
            child: SizedBox(
              width: 640,
              height: 905,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ColoredBox(
                    color: BrandColors.carbon,
                    child: Padding(
                      padding: const EdgeInsets.all(Spacing.lg),
                      child: Row(
                        spacing: Spacing.md,
                        children: [
                          const BrandLogo.emblem(width: 64),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.historyDocument,
                                  style: text.headlineSmall?.copyWith(
                                    color: BrandColors.gold,
                                  ),
                                ),
                                Text(
                                  shared.centerName,
                                  style: text.titleMedium?.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(Spacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(vehicle.title(context), style: text.titleLarge),
                          Text('${l10n.plate}: ${vehicle.plateNumber}'),
                          const Divider(height: Spacing.lg),
                          for (final record in records)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: Spacing.sm - 1,
                              ),
                              child: Row(
                                spacing: Spacing.md,
                                children: [
                                  SizedBox(
                                    width: 130,
                                    child: Text(
                                      context.formatDate(record.performedAt),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      context.pick(
                                        record.nameAr,
                                        record.nameEn,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: text.titleSmall,
                                    ),
                                  ),
                                  Text(
                                    record.amountPaid == 0
                                        ? shared.free
                                        : context.money(record.amountPaid),
                                  ),
                                ],
                              ),
                            ),
                          const Spacer(),
                          const Divider(height: Spacing.md),
                          if (total case final total?)
                            InfoRow(
                              label: l10n.historyTotal,
                              value: context.money(total),
                              emphasized: true,
                            ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.historyMade(
                                    context.formatDate(DateTime.now()),
                                  ),
                                  style: text.bodySmall,
                                ),
                              ),
                              Text(
                                page,
                                textDirection: TextDirection.ltr,
                                style: text.bodySmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}
