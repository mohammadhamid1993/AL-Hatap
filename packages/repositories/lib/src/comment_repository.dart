import 'package:models/models.dart';
import 'package:supabase/supabase.dart';

import 'remote.dart';

/// A product or a service: exactly one of the two.
typedef CommentTarget = ({String? productId, String? serviceId});

/// What people write under products and services, for everyone to read.
class CommentRepository {
  const CommentRepository(this._client);

  static const pageSize = 20;

  final SupabaseClient _client;

  /// Newest first, each followed later in the list by all its replies. A page
  /// holds [pageSize] comments, not counting replies. [before] is when the
  /// last comment of the previous page was written.
  Future<List<Comment>> page(CommentTarget target, {DateTime? before}) =>
      guard(() async {
        final rows = await _client.rpc<List<dynamic>>(
          'get_comments',
          params: {
            'p_product_id': target.productId,
            'p_service_id': target.serviceId,
            'p_before': before?.toUtc().toIso8601String(),
            'p_limit': pageSize,
          },
        );
        return rows.cast<Json>().map(Comment.fromJson).toList();
      });

  /// Fails with `comments_closed` when the centre does not take any.
  Future<void> add(CommentTarget target, String body, {String? parentId}) =>
      guard(
        () => _client.rpc<void>(
          'add_comment',
          params: {
            'p_body': body,
            'p_product_id': target.productId,
            'p_service_id': target.serviceId,
            'p_parent_id': parentId,
          },
        ),
      );

  /// One's own, or anybody's from the panel. Its replies go with it.
  Future<void> delete(String id) =>
      guard(() => _client.rpc<void>('delete_comment', params: {'p_id': id}));

  /// For one product or service, or everywhere without a [target].
  Future<void> setOpen({required bool open, CommentTarget? target}) => guard(
    () => _client.rpc<void>(
      'set_comments_open',
      params: {
        'p_open': open,
        'p_product_id': target?.productId,
        'p_service_id': target?.serviceId,
      },
    ),
  );

  /// Everything written anywhere, newest first. For the panel.
  Future<List<PanelComment>> latest({int page = 0}) => guard(() async {
    final rows = await _client
        .from('comments')
        .select(
          '*, profiles(*), products(name_ar, name_en, comments_open), '
          'services(name_ar, name_en, comments_open)',
        )
        .order('created_at')
        .range(page * pageSize, (page + 1) * pageSize - 1);
    return rows.map(PanelComment.fromJson).toList();
  });
}
