import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

import 'support.dart';

/// Stands in for OneSignal's API.
class FakeOneSignal {
  final sent = <Json>[];
  final keys = <String?>[];
  int status = 200;

  /// Null to accept every push, each under its own id.
  Json? answer;
  Json message = {};

  Future<HttpServer> start() async {
    final server = await HttpServer.bind(
      InternetAddress.anyIPv4,
      int.parse(Platform.environment['ONESIGNAL_PORT']!),
    );
    server.listen((request) async {
      keys.add(request.headers.value('authorization'));
      final body = await utf8.decodeStream(request);
      if (request.method == 'POST') sent.add(jsonDecode(body) as Json);
      request.response
        ..statusCode = request.method == 'POST' ? status : 200
        ..headers.contentType = ContentType.json
        ..write(
          jsonEncode(
            request.method == 'POST' ? answer ?? {'id': uuid()} : message,
          ),
        );
      await request.response.close();
    });
    return server;
  }
}

void main() {
  final secret = Platform.environment['PUSH_SECRET']!;
  final webhookSecret = Platform.environment['WEBHOOK_SECRET']!;
  final guest = Client.guest();
  final server = Client.server();
  final oneSignal = FakeOneSignal();
  late final HttpServer http;
  late final Client customer;
  late final String profile;

  setUpAll(() async {
    http = await oneSignal.start();
    customer = await Client.signUp('07800000099', 'Pushed');
    profile =
        (await customer.select('profiles?select=id')).single['id'] as String;
  });
  tearDownAll(() => http.close(force: true));

  Future<Response> wake([String? given]) => guest.send(
    'POST',
    '/functions/v1/push',
    const <String, Object>{},
    {'x-push-secret': ?given},
  );

  Future<Response> report(String id, String kind, [String? given]) =>
      guest.send(
        'POST',
        '/functions/v1/push/events',
        {'event_id': uuid(), 'kind': kind, 'message_id': id},
        {'x-webhook-secret': given ?? webhookSecret},
      );

  Future<String> notify([String type = 'order']) async {
    final row = await server.insert('notifications', {
      'profile_id': profile,
      'type': type,
      'entity_id': uuid(),
      'title_ar': 'تحديث الطلب',
      'title_en': 'Order update',
      'body_ar': 'طلبك جاهز.',
      'body_en': 'Your order is ready.',
    });
    return row['id'] as String;
  }

  Future<Json> log(String notification) async => (await server.select(
    'notification_logs?notification_id=eq.$notification&order=attempt.desc',
  )).first;

  test('strangers can neither send nor report', () async {
    expect((await wake()).status, 401);
    expect((await wake('wrong')).status, 401);
    expect((await report('x', 'message.push.received', 'wrong')).status, 401);
  });

  test('a push is accepted, then delivered', () async {
    oneSignal.sent.clear();
    final id = await notify();
    expect((await wake(secret)).ok, isTrue);

    final push = oneSignal.sent.singleWhere(
      (p) => p['include_aliases'].toString().contains(customer.userId),
    );
    final entry = await log(id);
    final messageId = entry['onesignal_id'] as String;
    expect(push['idempotency_key'], entry['id']);
    expect((push['contents'] as Json)['ar'], 'طلبك جاهز.');
    expect(
      push['web_url'],
      startsWith('https://app.example.com/account/orders/'),
    );
    expect(push['priority'], 10);
    expect(oneSignal.keys.last, 'Key test-key');
    expect(entry['status'], 'accepted');

    expect((await report(messageId, 'message.push.received')).ok, isTrue);
    expect((await log(id))['status'], 'delivered');
  });

  test('a service the centre tells about opens', () async {
    oneSignal.sent.clear();
    await notify('service');
    await wake(secret);
    expect(
      oneSignal.sent.single['web_url'],
      startsWith('https://app.example.com/services/item/'),
    );
  });

  test('what staff are told opens the panel', () async {
    oneSignal.sent.clear();
    await notify('staff_order');
    await wake(secret);
    expect(
      oneSignal.sent.single['web_url'],
      startsWith('https://panel.example.com/orders/view/'),
    );
  });

  test('delivery is also asked for', () async {
    oneSignal.message = {
      'successful': 0,
      'errored': 1,
      'failed': 0,
      'received': null,
    };
    final id = await notify();
    await wake(secret);
    await server.update('notification_logs?notification_id=eq.$id', {
      'due_at': '2026-01-01',
    });
    await wake(secret);
    final entry = await log(id);
    expect(entry['status'], 'failed');
    expect(entry['error_code'], 'delivery_error');
  });

  test('nobody subscribed is a failure, an outage is not', () async {
    oneSignal.answer = {
      'id': '',
      'errors': ['All included players are not subscribed'],
    };
    final unsubscribed = await notify();
    await wake(secret);
    expect((await log(unsubscribed))['error_code'], 'not_subscribed');

    oneSignal.status = 503;
    final delayed = await notify();
    await wake(secret);
    oneSignal.status = 200;
    expect((await log(delayed))['status'], 'queued');
  });
}
