import 'package:core/core.dart';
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

  /// Someone who visits without an account. A phone that already has one is
  /// only used again when the administrator insists.
  Future<void> _add() async {
    final l10n = AdminL10n.of(context);
    final router = GoRouter.of(context);
    final name = TextEditingController();
    final phone = TextEditingController();
    String? opened;
    final saved = await showFormDialog(
      context,
      title: l10n.newCustomer,
      fields: (_, _) => [
        AppTextField(
          controller: name,
          label: l10n.fullName,
          required: true,
          maxLength: 80,
        ),
        PhoneField(controller: phone),
        Text(l10n.newCustomerNote),
      ],
      onSave: () async {
        final operations = ref.read(operationsRepositoryProvider);
        try {
          opened = await operations.createCustomer(
            name: name.text.trim(),
            phone: phone.text,
          );
        } on RejectedFailure catch (failure) {
          final existing = switch (failure.detail) {
            {'profile_id': final String id} => id,
            _ => null,
          };
          if (existing == null || !mounted) rethrow;
          final open = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(l10n.customerExists),
              content: Text(
                failure.code == 'account_exists'
                    ? l10n.accountExistsMessage
                    : l10n.customerExistsMessage,
              ),
              actions: [
                if (failure.code == 'account_exists')
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(l10n.createAnyway),
                  ),
                FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(l10n.openCustomer),
                ),
              ],
            ),
          );
          if (open == null) rethrow;
          opened = open
              ? existing
              : await operations.createCustomer(
                  name: name.text.trim(),
                  phone: phone.text,
                  allowExisting: true,
                );
        }
      },
    );
    if (!saved) return;
    ref.invalidate(customersProvider);
    router.go(Routes.customer(opened!));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final customers = customersProvider(_text);
    return PageFrame(
      title: l10n.customers,
      onRefresh: () => ref.refresh(customers.future),
      actions: [
        IconButton(
          onPressed: () => context.go(Routes.reviews),
          tooltip: l10n.reviews,
          icon: const Icon(Icons.star_outline),
        ),
        IconButton(
          onPressed: () => context.go(Routes.passwordRequests),
          tooltip: l10n.passwordRequests,
          icon: const Icon(Icons.lock_reset),
        ),
        FilledButton.icon(
          onPressed: _add,
          icon: const Icon(Icons.add),
          label: Text(SharedL10n.of(context).add),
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
