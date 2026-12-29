import 'dart:async';
import 'dart:convert';

import 'package:core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:services/services.dart';
import 'package:supabase/supabase.dart';
import 'package:uuid/uuid.dart';

typedef Json = Map<String, dynamic>;

String newId() => const Uuid().v4();

/// Runs a server call and turns whatever goes wrong into an [AppFailure].
Future<T> guard<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on AppFailure {
    rethrow;
  } on Object catch (error, stackTrace) {
    Error.throwWithStackTrace(failureFrom(error), stackTrace);
  }
}

/// Removes files nothing refers to any more. One that stays behind does no
/// harm, so the change it belonged to is not reported as failed.
Future<void> cleanUp(Future<void> Function() remove) async {
  try {
    await remove();
  } on Object catch (error) {
    debugPrint('Files left behind: ${failureFrom(error).runtimeType}');
  }
}

AppFailure failureFrom(Object error) => switch (error) {
  // Raised by private.fail in the database.
  PostgrestException(code: 'P0001', :final message, :final details) =>
    RejectedFailure(message, detail: _decode(details), cause: error),
  // An expired or revoked session.
  PostgrestException(code: 'PGRST301' || 'PGRST303') => UnauthorizedFailure(
    cause: error,
  ),
  PostgrestException(code: '42501') => RejectedFailure(
    'forbidden',
    cause: error,
  ),
  PostgrestException(code: '23503') => RejectedFailure('in_use', cause: error),
  PostgrestException(code: '23505' || '23P01') => RejectedFailure(
    'already_exists',
    cause: error,
  ),
  PostgrestException(code: '23514' || '22P02' || '22003') => RejectedFailure(
    'invalid_value',
    cause: error,
  ),
  AuthRetryableFetchException() => NetworkFailure(cause: error),
  AuthSessionMissingException() => UnauthorizedFailure(cause: error),
  AuthException(code: 'refresh_token_not_found' || 'session_not_found') =>
    UnauthorizedFailure(cause: error),
  AuthException(:final code?) => RejectedFailure(code, cause: error),
  StorageException(statusCode: '413') => RejectedFailure(
    'file_too_large',
    cause: error,
  ),
  http.ClientException() || TimeoutException() => NetworkFailure(cause: error),
  _ => UnexpectedFailure(cause: error),
};

Object? _decode(Object? details) {
  if (details is! String || details.isEmpty) return null;
  try {
    return jsonDecode(details);
  } on FormatException {
    return null;
  }
}

/// Remembers the last good answer to each read, for use without a connection.
///
/// Writes never come here: booking and ordering need the server.
class OfflineCache {
  OfflineCache(this._store);

  static const _prefix = 'cache.';
  static const _index = 'cache_index';

  /// Device storage is small, above all in browsers.
  static const _maxEntries = 80;
  static const _personal = '${_prefix}me.';

  final KeyValueStore _store;

  /// True while the newest read had to be served from the device.
  final ValueNotifier<bool> offline = ValueNotifier(false);

  /// [personal] copies are erased by [clearPersonal].
  Future<List<Json>> read(
    String key,
    Future<List<Json>> Function() fetch, {
    bool personal = false,
  }) async {
    final fullKey = '${personal ? _personal : _prefix}$key';
    try {
      final rows = await guard(fetch);
      offline.value = false;
      try {
        await _store.setString(fullKey, jsonEncode(rows));
        await _forgetOldest(fullKey);
      } on Exception catch (error) {
        // A full or blocked store only costs the offline copy.
        debugPrint('Offline copy of $key not saved: ${error.runtimeType}');
      }
      return rows;
    } on NetworkFailure {
      offline.value = true;
      final saved = _store.getString(fullKey);
      if (saved == null) rethrow;
      return (jsonDecode(saved) as List).cast<Json>();
    }
  }

  Future<void> _forgetOldest(String newest) async {
    final keys = [
      for (final key in jsonDecode(_store.getString(_index) ?? '[]') as List)
        if (key != newest) key as String,
      newest,
    ];
    final excess = keys.length - _maxEntries;
    if (excess > 0) {
      final old = keys.take(excess).toSet();
      await _store.removeWhere(old.contains);
      keys.removeRange(0, excess);
    }
    await _store.setString(_index, jsonEncode(keys));
  }

  /// Called on sign-out, so the next person on this device sees nothing.
  Future<void> clearPersonal() =>
      _store.removeWhere((key) => key.startsWith(_personal));
}

/// Gives a request the same id for as long as its content stays the same, so
/// that trying again after a lost answer cannot create a second order.
class RequestId {
  String? _content;
  String _id = '';

  String forContent(Object? content) {
    final encoded = jsonEncode(content);
    if (encoded != _content) {
      _content = encoded;
      _id = newId();
    }
    return _id;
  }
}
