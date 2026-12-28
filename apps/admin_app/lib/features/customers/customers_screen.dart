import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import '../../widgets/search_field.dart';

class CustomersScreen extends ConsumerStatefulWidget {
  const CustomersScreen({super.key});

  @override
  ConsumerState<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends ConsumerState<CustomersScreen> {
  String _text = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final customers = customersProvider(_text);
    return PageFrame(
      title: l10n.customers,
      onRefresh: () => ref.refresh(customers.future),
      actions: [
        IconButton(
          onPressed: () => context.go(Routes.passwordRequests),
          tooltip: l10n.passwordRequests,
          icon: const Icon(Icons.lock_reset),
        ),
        FilledButton.icon(
          onPressed: () => context.go(Routes.newCustomer),
          icon: const Icon(Icons.add),
          label: Text(l10n.newCustomer),
        ),
      ],
      children: [
        SearchField(
          label: l10n.searchCustomers,
          onChanged: (text) => setState(() => _text = text),
        ),
        const SizedBox(height: Spacing.md),
        AsyncView(
          value: ref.watch(customers),
          onRetry: () => ref.invalidate(customers),
          builder: (page) => page.items.isEmpty
              ? EmptyState(
                  icon: Icons.group_outlined,
                  title: l10n.noCustomers,
                  message: l10n.noCustomersMessage,
                )
              : Column(
                  children: [
                    ResponsiveGrid(
                      minItemWidth: 300,
                      children: [
                        for (final customer in page.items)
                          PaddedCard(
                            onTap: () =>
                                context.go(Routes.customer(customer.id)),
                            children: [
                              Text(
                                customer.fullName ?? l10n.noName,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: Text(
                                  localIraqiPhone(customer.phone ?? ''),
                                  textDirection: TextDirection.ltr,
                                ),
                              ),
                              CustomerChips(customer),
                            ],
                          ),
                      ],
                    ),
                    MoreButton(
                      page: page,
                      onMore: () => ref.read(customers.notifier).loadMore(),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class CustomerChips extends StatelessWidget {
  const CustomerChips(this.customer, {super.key});

  final Profile customer;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    return Wrap(
      spacing: Spacing.sm,
      children: [
        if (customer.userId == null)
          StatusChip(
            label: l10n.withoutAccount,
            color: StatusColors.of(context).info,
          ),
        if (customer.isBlocked)
          StatusChip(
            label: l10n.blocked,
            color: Theme.of(context).colorScheme.error,
          ),
      ],
    );
  }
}

class PasswordRequestsScreen extends ConsumerWidget {
  const PasswordRequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    void changed() => ref
      ..invalidate(resetRequestsProvider)
      ..invalidate(dashboardProvider);
    return PageFrame(
      title: l10n.passwordRequests,
      maxWidth: 720,
      onRefresh: () => ref.refresh(resetRequestsProvider.future),
      children: [
        Text(l10n.passwordRequestsNote),
        const SizedBox(height: Spacing.md),
        AsyncView(
          value: ref.watch(resetRequestsProvider),
          onRetry: () => ref.invalidate(resetRequestsProvider),
          builder: (requests) => requests.isEmpty
              ? EmptyState(
                  icon: Icons.lock_reset,
                  title: l10n.noPasswordRequests,
                  message: l10n.nothingWaiting,
                )
              : Column(
                  spacing: Spacing.md,
                  children: [
                    for (final request in requests)
                      PaddedCard(
                        children: [
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              localIraqiPhone(request.phone),
                              textDirection: TextDirection.ltr,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          Text(context.formatDateTime(request.createdAt)),
                          if (request.status == ResetStatus.issued)
                            Text(l10n.codeAlreadyIssued),
                          const SizedBox(height: Spacing.sm),
                          Wrap(
                            spacing: Spacing.sm,
                            runSpacing: Spacing.sm,
                            children: [
                              ActionButton(
                                label: l10n.issueCode,
                                onPressed: () async {
                                  final code = await ref
                                      .read(operationsRepositoryProvider)
                                      .issueReset(request.id);
                                  if (context.mounted) {
                                    await showIssuedCode(
                                      context,
                                      ref,
                                      code: code,
                                      title: l10n.passwordCode,
                                      message: l10n.passwordCodeMessage(
                                        code.code,
                                      ),
                                    );
                                  }
                                  changed();
                                },
                              ),
                              ActionButton(
                                label: l10n.reject,
                                style: ActionStyle.outlined,
                                onPressed: () async {
                                  await ref
                                      .read(operationsRepositoryProvider)
                                      .rejectReset(request.id);
                                  changed();
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}
