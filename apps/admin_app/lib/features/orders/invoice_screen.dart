import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:design_system/design_system.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pdf;
import 'package:printing/printing.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import '../../widgets/common.dart';

/// Shows the invoice as it will be printed.
///
/// The page is drawn by Flutter and placed in the PDF as a picture, because the
/// brand font lacks the joined letter forms that PDF libraries need for Arabic.
class InvoiceScreen extends ConsumerStatefulWidget {
  const InvoiceScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends ConsumerState<InvoiceScreen> {
  final _paper = GlobalKey();

  Future<Uint8List> _pdf() async {
    final boundary =
        _paper.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    final aspect = image.height / image.width;
    image.dispose();
    final document = pdf.Document()
      ..addPage(
        pdf.Page(
          // Longer orders get a longer page rather than smaller text.
          pageFormat: PdfPageFormat(
            PdfPageFormat.a5.width,
            (PdfPageFormat.a5.width * aspect).clamp(
              PdfPageFormat.a5.height,
              double.infinity,
            ),
          ),
          margin: pdf.EdgeInsets.zero,
          build: (_) => pdf.Align(
            alignment: pdf.Alignment.topCenter,
            child: pdf.Image(
              pdf.MemoryImage(png!.buffer.asUint8List()),
              fit: pdf.BoxFit.fitWidth,
            ),
          ),
        ),
      );
    return document.save();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final order = ref.watch(orderProvider(widget.id));
    final centre = ref.watch(centreProvider).value;
    return PageFrame(
      title: l10n.invoice,
      maxWidth: 560,
      children: [
        if (order.hasValue && order.value == null)
          const NothingHere()
        else
          AsyncView(
            value: order,
            onRetry: () => ref.invalidate(orderProvider(widget.id)),
            builder: (order) {
              final name = 'invoice-${order!.orderNumber}.pdf';
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Spacing.md,
                children: [
                  Wrap(
                    spacing: Spacing.sm,
                    runSpacing: Spacing.sm,
                    children: [
                      ActionButton(
                        label: l10n.print,
                        icon: Icons.print_outlined,
                        onPressed: () async {
                          final bytes = await _pdf();
                          await Printing.layoutPdf(
                            name: name,
                            onLayout: (_) => bytes,
                          );
                        },
                      ),
                      ActionButton(
                        label: l10n.shareInvoice,
                        icon: Icons.share_outlined,
                        style: ActionStyle.outlined,
                        onPressed: () async => ref
                            .read(deviceServicesProvider)
                            .shareFile(name, 'application/pdf', await _pdf()),
                      ),
                    ],
                  ),
                  FittedBox(
                    child: RepaintBoundary(
                      key: _paper,
                      child: _Paper(order: order, centre: centre),
                    ),
                  ),
                ],
              );
            },
          ),
      ],
    );
  }
}

/// Always light and at normal text size, whatever the panel looks like.
class _Paper extends StatelessWidget {
  const _Paper({required this.order, required this.centre});

  final Order order;
  final CentreInfo? centre;

  @override
  Widget build(BuildContext context) => MediaQuery(
    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
    child: Theme(
      data: BrandTheme.light,
      child: Builder(
        builder: (context) {
          final l10n = AdminL10n.of(context);
          final shared = SharedL10n.of(context);
          final text = Theme.of(context).textTheme;
          final order = this.order;
          return Container(
            width: 480,
            color: Colors.white,
            padding: const EdgeInsets.all(Spacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: BrandLogo(width: 200)),
                const SizedBox(height: Spacing.md),
                Text(shared.centerName, style: text.titleLarge),
                if (centre?.addressAr case final address?)
                  Text(context.pick(address, centre?.addressEn)),
                if (centre?.whatsappPhone case final phone?)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      localIraqiPhone(phone),
                      textDirection: TextDirection.ltr,
                    ),
                  ),
                const Divider(height: Spacing.lg),
                InfoRow(
                  label: l10n.orderNumber(order.orderNumber),
                  value: context.formatDateTime(order.createdAt),
                ),
                if (order.customerName case final name?)
                  InfoRow(label: l10n.customer, value: name),
                if (order.customerPhone case final phone?)
                  InfoRow(label: shared.phone, value: localIraqiPhone(phone)),
                InfoRow(
                  label: l10n.receiving,
                  value: shared.fulfillment(order.fulfillment.wireValue),
                ),
                const Divider(height: Spacing.lg),
                for (final item in order.items)
                  InfoRow(
                    label:
                        '${context.pick(item.nameAr, item.nameEn)}\n'
                        '${item.quantity} × ${context.money(item.unitPrice)}',
                    value: context.money(item.lineTotal),
                  ),
                const Divider(height: Spacing.lg),
                InfoRow(
                  label: shared.subtotal,
                  value: context.money(order.subtotal),
                ),
                if (order.discount > 0)
                  InfoRow(
                    label: shared.discountWithCode(order.couponCode ?? ''),
                    value: '−${context.money(order.discount)}',
                  ),
                if (order.fulfillment == FulfillmentMethod.delivery)
                  InfoRow(
                    label: shared.deliveryFee,
                    value: context.money(order.deliveryFee),
                  ),
                InfoRow(
                  label: shared.total,
                  value: context.money(order.total),
                  emphasized: true,
                ),
                Text(shared.payInCash),
              ],
            ),
          );
        },
      ),
    ),
  );
}
