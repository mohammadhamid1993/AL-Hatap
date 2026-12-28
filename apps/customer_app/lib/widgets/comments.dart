import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../l10n/customer_l10n.dart';
import '../routes.dart';
import '../state.dart';

/// What people wrote about a product or service, and a place to write.
class CommentsSection extends ConsumerWidget {
  const CommentsSection({
    required this.target,
    required this.count,
    required this.isOpen,
    super.key,
  });

  final CommentTarget target;
  final int count;

  /// Whether the centre takes comments on this one.
  final bool isOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final canWrite =
        isOpen && (ref.watch(centreProvider).value?.commentsEnabled ?? true);
    // Closed before anybody wrote: nothing to say.
    if (!canWrite && count == 0) return const SizedBox.shrink();
    final comments = commentsProvider(target);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(count == 0 ? l10n.comments : '${l10n.comments} ($count)'),
        if (canWrite) _Composer(target: target) else Text(l10n.commentsClosed),
        const SizedBox(height: Spacing.md),
        AsyncView(
          value: ref.watch(comments),
          onRetry: () => ref.invalidate(comments),
          builder: (page) => page.items.isEmpty
              ? Text(l10n.commentsEmpty)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.md,
                  children: [
                    for (final comment in page.threads)
                      _Thread(
                        key: ValueKey(comment.id),
                        target: target,
                        comment: comment,
                        replies: page.repliesTo(comment.id).toList(),
                        canReply: canWrite,
                      ),
                    if (page.hasMore)
                      ActionButton(
                        label: SharedL10n.of(context).loadMore,
                        style: ActionStyle.outlined,
                        onPressed: () => ref.read(comments.notifier).loadMore(),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}

void _changed(WidgetRef ref, CommentTarget target) {
  ref.invalidate(commentsProvider(target));
  // The number of comments is theirs.
  liveTables[target.productId == null ? 'services' : 'products']!.forEach(
    ref.invalidate,
  );
}

class _Composer extends ConsumerStatefulWidget {
  const _Composer({required this.target, this.answering, this.onSent});

  final CommentTarget target;
  final Comment? answering;
  final VoidCallback? onSent;

  @override
  ConsumerState<_Composer> createState() => _ComposerState();
}

class _ComposerState extends ConsumerState<_Composer> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    await ref
        .read(commentRepositoryProvider)
        .add(widget.target, _text.text.trim(), parentId: widget.answering?.id);
    if (!mounted) return;
    _text.clear();
    _changed(ref, widget.target);
    widget.onSent?.call();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    if (ref.watch(userIdProvider) == null) {
      return OutlinedButton.icon(
        onPressed: () =>
            context.go(Routes.signIn(GoRouterState.of(context).uri.toString())),
        icon: const Icon(Icons.login),
        label: Text(l10n.commentSignIn),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.sm,
      children: [
        TextField(
          controller: _text,
          autofocus: widget.answering != null,
          minLines: 1,
          maxLines: 5,
          maxLength: 500,
          decoration: InputDecoration(
            hintText: widget.answering == null
                ? l10n.commentWrite
                : l10n.replyTo(_author(context, widget.answering!)),
            // Only the end of the space needs a number.
            counterText: '',
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: ValueListenableBuilder(
            valueListenable: _text,
            builder: (context, value, _) => ActionButton(
              label: l10n.commentSend,
              icon: Icons.send_outlined,
              onPressed: value.text.trim().isEmpty ? null : _send,
            ),
          ),
        ),
      ],
    );
  }
}

String _author(BuildContext context, Comment comment) => comment.byStaff
    ? CustomerL10n.of(context).appTitle
    : comment.authorName ?? CustomerL10n.of(context).someone;

class _Thread extends StatefulWidget {
  const _Thread({
    required this.target,
    required this.comment,
    required this.replies,
    required this.canReply,
    super.key,
  });

  final CommentTarget target;
  final Comment comment;
  final List<Comment> replies;
  final bool canReply;

  @override
  State<_Thread> createState() => _ThreadState();
}

class _ThreadState extends State<_Thread> {
  bool _answering = false;

  @override
  Widget build(BuildContext context) => PaddedCard(
    children: [
      _Entry(
        widget.comment,
        target: widget.target,
        onReply: widget.canReply
            ? () => setState(() => _answering = !_answering)
            : null,
      ),
      if (widget.replies.isNotEmpty || _answering)
        Container(
          margin: const EdgeInsetsDirectional.only(
            start: Spacing.md,
            top: Spacing.sm,
          ),
          padding: const EdgeInsetsDirectional.only(start: Spacing.md),
          decoration: BoxDecoration(
            border: BorderDirectional(
              start: BorderSide(
                color: Theme.of(context).colorScheme.outlineVariant,
                width: 2,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.md,
            children: [
              for (final reply in widget.replies)
                _Entry(reply, target: widget.target),
              if (_answering)
                _Composer(
                  target: widget.target,
                  answering: widget.comment,
                  onSent: () => setState(() => _answering = false),
                ),
            ],
          ),
        ),
    ],
  );
}

class _Entry extends ConsumerWidget {
  const _Entry(this.comment, {required this.target, this.onReply});

  final Comment comment;
  final CommentTarget target;
  final VoidCallback? onReply;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l10n = CustomerL10n.of(context);
    if (!await confirm(
      context,
      title: l10n.commentDelete,
      message: comment.parentId == null ? l10n.commentDeleteMessage : '',
      action: SharedL10n.of(context).delete,
    )) {
      return;
    }
    if (!context.mounted) return;
    await runAction(context, () async {
      await ref.read(commentRepositoryProvider).delete(comment.id);
      _changed(ref, target);
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Spacing.sm,
      children: [
        if (comment.byStaff)
          const BrandLogo.emblem(width: 40)
        else
          Avatar(name: comment.authorName, path: comment.avatarPath),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Spacing.xs,
            children: [
              Wrap(
                spacing: Spacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    _author(context, comment),
                    style: theme.textTheme.titleSmall,
                  ),
                  if (comment.byStaff)
                    StatusChip(
                      label: l10n.centreBadge,
                      color: StatusColors.of(context).success,
                    ),
                  Text(
                    context.formatDate(comment.createdAt),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Text(comment.body),
              if (onReply != null || comment.isMine)
                Wrap(
                  children: [
                    if (onReply case final onReply?)
                      TextButton.icon(
                        onPressed: onReply,
                        icon: const Icon(Icons.reply, size: 18),
                        label: Text(l10n.reply),
                      ),
                    if (comment.isMine)
                      TextButton.icon(
                        onPressed: () => _delete(context, ref),
                        icon: const Icon(Icons.delete_outline, size: 18),
                        label: Text(SharedL10n.of(context).delete),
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
