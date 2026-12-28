import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

final _url = Platform.environment['API_URL']!;
final _publishableKey = Platform.environment['PUBLISHABLE_KEY']!;
final _secretKey = Platform.environment['SECRET_KEY']!;

typedef Json = Map<String, dynamic>;

/// One caller of the API. Without a token it is a guest.
class Client {
  Client._(this._key, this._token);

  factory Client.guest() => Client._(_publishableKey, null);

  /// Bypasses row security; for test set-up only.
  factory Client.server() => Client._(_secretKey, null);

  final String _key;
  String? _token;
  late final String userId;

  static Future<Client> signUp(String phone, String name) async {
    final client = Client.guest();
    final response = await client.send('POST', '/auth/v1/signup', {
      'email': '$phone@gmail.com',
      'password': 'secret-123',
      'data': {'full_name': name},
    });
    final body = response.json as Json;
    client
      .._token = body['access_token'] as String
      ..userId = (body['user'] as Json)['id'] as String;
    return client;
  }

  /// Names of the tables with changes this client is told about, as they come.
  /// Completes once the server listens.
  Future<Stream<String>> watch(List<String> tables) async {
    // Closed when nobody listens any more.
    final address =
        '${_url.replaceFirst('http', 'ws')}/realtime/v1/websocket'
        '?apikey=$_key&vsn=1.0.0';
    // ignore: close_sinks
    final socket = await WebSocket.connect(address);
    final ready = Completer<void>();
    // ignore: close_sinks
    final changes = StreamController<String>.broadcast(onCancel: socket.close);
    socket
      ..listen((message) {
        final event = jsonDecode(message as String) as Json;
        final payload = event['payload'] as Json;
        switch (event['event']) {
          // Sent when the database listens too, later than the first reply.
          case 'system' when payload['extension'] == 'postgres_changes':
            if (payload['status'] == 'ok') {
              ready.complete();
            } else {
              ready.completeError(StateError(message));
            }
          case 'postgres_changes':
            changes.add((payload['data'] as Json)['table'] as String);
        }
      })
      ..add(
        jsonEncode({
          'topic': 'realtime:changes',
          'event': 'phx_join',
          'ref': '1',
          'payload': {
            'access_token': _token ?? _key,
            'config': {
              'postgres_changes': [
                for (final table in tables)
                  {'event': '*', 'schema': 'public', 'table': table},
              ],
            },
          },
        }),
      );
    await ready.future.timeout(const Duration(seconds: 30));
    return changes.stream;
  }

  Future<Response> send(
    String method,
    String path, [
    Object? body,
    Map<String, String> headers = const {},
  ]) async {
    final request = http.Request(method, Uri.parse('$_url$path'))
      ..headers.addAll({
        'apikey': _key,
        if (_token != null) 'authorization': 'Bearer $_token',
        ...headers,
      });
    if (body is Uint8List) {
      request.bodyBytes = body;
    } else if (body != null) {
      request.headers['content-type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final response = await http.Response.fromStream(await request.send());
    return Response(response.statusCode, response.body);
  }

  Future<Response> rpc(String name, [Json args = const {}]) =>
      send('POST', '/rest/v1/rpc/$name', args);

  Future<List<Json>> select(String query) async {
    final response = await send('GET', '/rest/v1/$query');
    return (response.json as List).cast();
  }

  Future<Json> insert(String table, Json row) async {
    final response = await send('POST', '/rest/v1/$table', row, {
      'prefer': 'return=representation',
    });
    if (!response.ok) throw StateError('insert $table: ${response.body}');
    return (response.json as List).single as Json;
  }

  Future<Response> update(String query, Json values) =>
      send('PATCH', '/rest/v1/$query', values);

  Future<Response> upload(
    String bucket,
    String path, {
    String type = 'image/png',
  }) => send(
    'POST',
    '/storage/v1/object/$bucket/$path',
    Uint8List.fromList(List.filled(64, 1)),
    {'content-type': type},
  );

  /// Enrols an authenticator app and signs in with its code.
  Future<void> passSecondFactor() async {
    final enrolled = await send('POST', '/auth/v1/factors', {
      'factor_type': 'totp',
      'friendly_name': 'test',
    });
    final factor = enrolled.json as Json;
    final id = factor['id'] as String;
    final challenge = await send('POST', '/auth/v1/factors/$id/challenge', {});
    final verified = await send('POST', '/auth/v1/factors/$id/verify', {
      'challenge_id': (challenge.json as Json)['id'],
      'code': _totp((factor['totp'] as Json)['secret'] as String),
    });
    if (!verified.ok) throw StateError('MFA: ${verified.body}');
    _token = (verified.json as Json)['access_token'] as String;
  }
}

class Response {
  const Response(this.status, this.body);

  final int status;
  final String body;

  bool get ok => status >= 200 && status < 300;
  Object? get json => jsonDecode(body);

  /// The stable error code raised by the database.
  String? get error => ok ? null : (json as Json)['message'] as String?;
}

final _random = Random.secure();

String uuid() {
  final bytes = List.generate(16, (_) => _random.nextInt(256));
  bytes[6] = bytes[6] & 0x0f | 0x40;
  bytes[8] = bytes[8] & 0x3f | 0x80;
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
      '${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
}

/// RFC 6238 with the defaults every authenticator app uses.
String _totp(String base32Secret) {
  const alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567';
  final bits = base32Secret
      .replaceAll('=', '')
      .split('')
      .map((c) => alphabet.indexOf(c).toRadixString(2).padLeft(5, '0'))
      .join();
  final key = [
    for (var i = 0; i + 8 <= bits.length; i += 8)
      int.parse(bits.substring(i, i + 8), radix: 2),
  ];
  final counter = ByteData(8)
    ..setUint64(0, DateTime.now().millisecondsSinceEpoch ~/ 30000);
  final hash = Hmac(sha1, key).convert(counter.buffer.asUint8List()).bytes;
  final offset = hash.last & 0x0f;
  final value =
      ByteData.sublistView(Uint8List.fromList(hash)).getUint32(offset) &
      0x7fffffff;
  return (value % 1000000).toString().padLeft(6, '0');
}
