import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

/// Everything customers wrote under products and services.
class CommentsScreen extends ConsumerWidget {
  const CommentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final centre = ref.watch(centreProvider).value;
    return PageFrame(
      title: l10n.comments,
      maxWidth: 720,
      onRefresh: () => ref.refresh(latestCommentsProvider.future),
      actions: [
        OutlinedButton.icon(
          onPressed: () => context.go(Routes.reviews),
          icon: const Icon(Icons.star_outline),
          label: Text(l10n.reviews),
        ),
      ],
      children: [
        if (centre != null)
          PaddedCard(
            children: [
              Toggle(
                label: l10n.commentsEverywhere,
                value: centre.commentsEnabled,
                onChanged: (open) => runAction(context, () async {
                  await ref.read(commentRepositoryProvider).setOpen(open: open);
                  ref.invalidate(centreProvider);
                }),
              ),
            ],
          ),
        const SizedBox(height: Spacing.md),
        AsyncView(
          value: ref.watch(latestCommentsProvider),
          onRetry: () => ref.invalidate(latestCommentsProvider),
          builder: (page) => page.items.isEmpty
              ? EmptyState(
                  icon: Icons.forum_outlined,
                  title: l10n.noComments,
                  message: l10n.noCommentsMessage,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.md,
                  children: [
                    for (final comment in page.items) _Comment(comment),
                    MoreButton(
                      page: page,
                      onMore: () =>
                          ref.read(latestCommentsProvider.notifier).loadMore(),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _Comment extends ConsumerWidget {
  const _Comment(this.comment);

  final PanelComment comment;

  CommentTarget get _target =>
      (productId: comment.productId, serviceId: comment.serviceId);

  Future<void> _reply(BuildContext context, WidgetRef ref) async {
    final l10n = AdminL10n.of(context);
    final text = TextEditingController();
    final sent = await showFormDialog(
      context,
      title: l10n.reply,
      action: l10n.send,
      fields: (_, _) => [
        Text(comment.body),
        AppTextField(
          controller: text,
          label: l10n.replyText,
          required: true,
          maxLength: 500,
          maxLines: 3,
        ),
      ],
      onSave: () => ref
          .read(commentRepositoryProvider)
          .add(
            _target,
            text.text.trim(),
            // Replies stay one level deep.
            parentId: comment.parentId ?? comment.id,
          ),
    );
    if (sent) ref.invalidate(latestCommentsProvider);
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l10n = AdminL10n.of(context);
    if (!await confirm(
      context,
      title: l10n.deleteComment,
      message: comment.parentId == null
          ? l10n.deleteCommentMessage
          : comment.body,
      action: SharedL10n.of(context).delete,
    )) {
      return;
    }
    await ref.read(commentRepositoryProvider).delete(comment.id);
    ref.invalidate(latestCommentsProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final theme = Theme.of(context);
    final subject = comment.subject;
    return PaddedCard(
      children: [
        Row(
          spacing: Spacing.sm,
          children: [
            if (comment.byStaff)
              const BrandLogo.emblem(width: 40)
            else
              Avatar(
                name: comment.customer?.fullName,
                path: comment.customer?.avatarPath,
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    comment.byStaff
                        ? '${l10n.centreReply} · '
                              '${comment.customer?.fullName ?? ''}'
                        : comment.customer?.fullName ?? l10n.deletedCustomer,
                    style: theme.textTheme.titleSmall,
                  ),
                  Text(
                    '${context.pick(subject.nameAr, subject.nameEn)} · '
                    '${context.formatDateTime(comment.createdAt)}',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: Spacing.sm),
        Text(comment.body),
        Wrap(
          spacing: Spacing.xs,
          children: [
            TextButton.icon(
              onPressed: subject.commentsOpen
                  ? () => _reply(context, ref)
                  : null,
              icon: const Icon(Icons.reply),
              label: Text(l10n.reply),
            ),
            ActionButton(
              label: SharedL10n.of(context).delete,
              icon: Icons.delete_outline,
              style: ActionStyle.text,
              onPressed: () => _delete(context, ref),
            ),
            ActionButton(
              label: subject.commentsOpen
                  ? l10n.closeComments
                  : l10n.openComments,
              icon: subject.commentsOpen
                  ? Icons.comments_disabled_outlined
                  : Icons.comment_outlined,
              style: ActionStyle.text,
              onPressed: () =>
                  setCommentsOpen(ref, _target, open: !subject.commentsOpen),
            ),
          ],
        ),
      ],
    );
  }
}

Future<void> setCommentsOpen(
  WidgetRef ref,
  CommentTarget target, {
  required bool open,
}) async {
  await ref.read(commentRepositoryProvider).setOpen(open: open, target: target);
  ref.invalidate(latestCommentsProvider);
  if (target.productId case final id?) {
    ref.invalidate(panelProductProvider(id));
  } else {
    ref.invalidate(panelServicesProvider);
  }
}

/// Opens or closes the comments of one product or service at once.
class CommentsToggle extends ConsumerStatefulWidget {
  const CommentsToggle({required this.target, required this.isOpen, super.key});

  final CommentTarget target;
  final bool isOpen;

  @override
  ConsumerState<CommentsToggle> createState() => _CommentsToggleState();
}

class _CommentsToggleState extends ConsumerState<CommentsToggle> {
  /// Kept here: the form around it holds the product as it was opened.
  late bool _isOpen = widget.isOpen;

  @override
  Widget build(BuildContext context) => Toggle(
    label: AdminL10n.of(context).takesComments,
    value: _isOpen,
    onChanged: (open) => runAction(context, () async {
      await setCommentsOpen(ref, widget.target, open: open);
      if (mounted) setState(() => _isOpen = open);
    }),
  );
}
