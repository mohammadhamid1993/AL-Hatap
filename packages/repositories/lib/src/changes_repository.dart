import 'dart:async';

import 'package:supabase/supabase.dart';

/// Tells which tables changed on the server while someone is looking.
class ChangesRepository {
  const ChangesRepository(this._client);

  final SupabaseClient _client;

  /// Names of tables with a change this user may see. A null means that some
  /// changes may have been missed, such as after a lost connection.
  ///
  /// Only signals: the rows themselves are read again through the usual
  /// queries, so that every rule about who sees what is in one place.
  Stream<String?> watch(Iterable<String> tables) {
    late final StreamController<String?> changes;
    RealtimeChannel? channel;
    var wasOpen = false;
    changes = StreamController(
      onListen: () {
        final opening = _client.channel('changes');
        for (final table in tables) {
          opening.onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: table,
            callback: (_) {
              if (!changes.isClosed) changes.add(table);
            },
          );
        }
        channel = opening.subscribe((status, _) {
          if (status != RealtimeSubscribeStatus.subscribed) return;
          // The pages have just been loaded when it opens the first time.
          if (wasOpen && !changes.isClosed) changes.add(null);
          wasOpen = true;
        });
      },
      onCancel: () async {
        final open = channel;
        if (open != null) await _client.removeChannel(open);
        await changes.close();
      },
    );
    return changes.stream;
  }
}
