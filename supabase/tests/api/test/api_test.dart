import 'package:test/test.dart';

import 'support.dart';

void main() {
  const customerCount = 8;
  final server = Client.server();
  late final Client admin;
  late final List<Client> customers;
  late final String oilChange;
  late final String category;

  Future<String> newProduct(int stock) async {
    final product = await server.insert('products', {
      'category_id': category,
      'name_ar': 'منتج ${uuid()}',
      'price': 10000,
      'fits_all_vehicles': true,
    });
    final id = product['id'] as String;
    final adjusted = await admin.rpc('adjust_inventory', {
      'p_request_id': uuid(),
      'p_product_id': id,
      'p_delta': stock,
      'p_reason': 'restock',
    });
    expect(adjusted.ok, isTrue, reason: adjusted.body);
    return id;
  }

  Future<void> grantAdmin(Client client) => server.insert('admin_users', {
    'user_id': client.userId,
    'is_owner': true,
  });

  Json orderArgs(String product, int quantity, {String? requestId}) => {
    'p_request_id': requestId ?? uuid(),
    'p_items': [
      {'product_id': product, 'quantity': quantity},
    ],
    'p_fulfillment': 'pickup',
    'p_expected_total': 10000 * quantity,
  };

  Future<String> profileOf(Client customer) async =>
      (await customer.select('profiles?select=id')).single['id'] as String;

  setUpAll(() async {
    admin = await Client.signUp('07800000000', 'Admin');
    await grantAdmin(admin);
    await admin.passSecondFactor();
    customers = await Future.wait([
      for (var i = 1; i <= customerCount; i++)
        Client.signUp('0780000000$i', 'Customer $i'),
    ]);

    final oilCategory = (await server.select(
      'service_categories?code=eq.oil_change',
    )).single['id'];
    oilChange =
        (await server.insert('services', {
              'category_id': oilCategory,
              'name_ar': 'زيت',
              'price': 40000,
              'duration_minutes': 30,
              'counts_for_loyalty': true,
            }))['id']
            as String;
    category =
        (await server.insert('product_categories', {'name_ar': 'اختبار'}))['id']
            as String;
    for (var day = 0; day < 7; day++) {
      await server.insert('business_hours', {
        'weekday': day,
        'opens_at': '09:00',
        'closes_at': '17:00',
      });
    }
  });

  group('at the same moment', () {
    test('one slot goes to one of many customers', () async {
      final vehicles = await Future.wait([
        for (final customer in customers)
          customer.insert('vehicles', {
            'other_make': 'X',
            'other_model': 'X',
            'year': 2020,
            'plate_number': '1',
          }),
      ]);
      final day = DateTime.now().toUtc().add(const Duration(days: 3));
      final date = day.toIso8601String().substring(0, 10);

      final results = await Future.wait([
        for (final (i, customer) in customers.indexed)
          customer.rpc('create_booking', {
            'p_request_id': uuid(),
            'p_vehicle_id': vehicles[i]['id'],
            'p_service_ids': [oilChange],
            'p_starts_at': '${date}T10:00:00+03:00',
          }),
      ]);

      expect(results.where((r) => r.ok), hasLength(1));
      expect(
        results.where((r) => !r.ok).map((r) => r.error),
        everyElement('slot_unavailable'),
      );
      expect(await server.select('bookings?select=id'), hasLength(1));
    });

    test('a request sent many times creates one order', () async {
      final product = await newProduct(5);
      final args = orderArgs(product, 1, requestId: uuid());

      final results = await Future.wait([
        for (var i = 0; i < 8; i++) customers.first.rpc('create_order', args),
      ]);

      expect(results.map((r) => r.ok), everyElement(isTrue));
      expect(results.map((r) => r.body).toSet(), hasLength(1));
      expect(
        await server.select('order_items?product_id=eq.$product'),
        hasLength(1),
      );
    });

    test('the last items go to one of many orders', () async {
      final product = await newProduct(3);
      final orders = await Future.wait([
        for (final customer in customers)
          customer.rpc('create_order', orderArgs(product, 2)),
      ]);

      final results = await Future.wait([
        for (final order in orders)
          admin.rpc('set_order_status', {
            'p_order_id': (order.json as Json)['id'],
            'p_status': 'preparing',
          }),
      ]);

      expect(results.where((r) => r.ok), hasLength(1));
      expect(
        results.where((r) => !r.ok).map((r) => r.error),
        everyElement('insufficient_stock'),
      );
      final stock = await admin.select('inventory?product_id=eq.$product');
      expect(stock.single['quantity'], 1);
    });

    test('an order confirmed many times is deducted once', () async {
      final product = await newProduct(10);
      final order = await customers.first.rpc(
        'create_order',
        orderArgs(product, 2),
      );

      final results = await Future.wait([
        for (var i = 0; i < 6; i++)
          admin.rpc('set_order_status', {
            'p_order_id': (order.json as Json)['id'],
            'p_status': 'preparing',
          }),
      ]);

      expect(results.where((r) => r.ok), hasLength(1));
      final stock = await admin.select('inventory?product_id=eq.$product');
      expect(stock.single['quantity'], 8);
    });

    test('nine oil changes earn each customer exactly one reward', () async {
      final profiles = await Future.wait(customers.map(profileOf));

      final results = await Future.wait([
        for (var i = 0; i < 9; i++)
          for (final profile in profiles)
            admin.rpc('record_visit', {
              'p_request_id': uuid(),
              'p_profile_id': profile,
              'p_service_id': oilChange,
              'p_amount_paid': 40000,
            }),
      ]);

      expect(results.map((r) => r.ok), everyElement(isTrue));
      final accounts = await admin.select(
        'loyalty_accounts?punches=neq.0&select=profile_id',
      );
      expect(accounts, isEmpty);
      expect(
        await admin.select('loyalty_rewards?status=eq.available'),
        hasLength(customerCount),
      );
    });
  });

  group('sign-in', () {
    Future<Response> signIn(String phone, String password) =>
        Client.guest().send('POST', '/auth/v1/token?grant_type=password', {
          'email': '$phone@gmail.com',
          'password': password,
        });

    test('a one-time-code request cannot reserve a phone', () async {
      await Client.guest().send('POST', '/auth/v1/otp', {
        'email': '07899999999@gmail.com',
      });

      expect(
        await server.select('profiles?phone=eq.%2B9647899999999'),
        isEmpty,
      );
    });

    test('an account cannot be moved to a real mailbox', () async {
      final client = await Client.signUp('07800000011', 'Mover');

      final result = await client.send('PUT', '/auth/v1/user', {
        'email': 'real@example.com',
      });

      expect(result.ok, isFalse);
      expect((await signIn('07800000011', 'secret-123')).ok, isTrue);
    });

    test('a forgotten password is replaced with a code', () async {
      const phone = '07800000012';
      final client = await Client.signUp(phone, 'Forgetful');
      final guest = Client.guest();
      await guest.rpc('request_password_reset', {'p_phone': phone});
      final request = (await admin.select(
        'password_reset_requests?select=id&user_id=eq.${client.userId}',
      )).single;
      final issued = await admin.rpc('issue_password_reset', {
        'p_request_id': request['id'],
      });
      final code = (issued.json as Json)['code'] as String;

      Future<int> reset(String code, String password) async =>
          (await guest.send('POST', '/functions/v1/reset-password', {
            'phone': phone,
            'code': code,
            'password': password,
          })).status;
      expect(await reset('WRONG', 'new-secret-1'), 400);
      expect(await reset(code, 'short'), 400);
      expect(await reset(code, 'new-secret-1'), 200);
      expect(await reset(code, 'new-secret-2'), 400);

      expect((await signIn(phone, 'secret-123')).ok, isFalse);
      expect((await signIn(phone, 'new-secret-1')).ok, isTrue);
    });

    test('an administrator needs the second factor', () async {
      final second = await Client.signUp('07800000009', 'Second');
      await grantAdmin(second);
      const args = {'p_from': '2026-01-01', 'p_to': '2026-01-31'};

      expect((await second.rpc('dashboard_summary', args)).error, 'forbidden');
      await second.passSecondFactor();
      expect((await second.rpc('dashboard_summary', args)).ok, isTrue);
    });

    test('a deleted account can no longer be used', () async {
      final leaving = await Client.signUp('07800000010', 'Leaving');

      expect((await leaving.rpc('delete_my_account')).ok, isTrue);
      expect(await leaving.select('profiles?select=id'), isEmpty);
      expect((await signIn('07800000010', 'secret-123')).ok, isFalse);
    });
  });

  group('files', () {
    test('vehicle photos are private to their owner', () async {
      final [owner, other, ...] = customers;
      final path = '${owner.userId}/car.png';

      expect((await owner.upload('vehicles', path)).ok, isTrue);
      Future<bool> canRead(Client client) async =>
          (await client.send('GET', '/storage/v1/object/vehicles/$path')).ok;
      expect(await canRead(owner), isTrue);
      expect(await canRead(admin), isTrue);
      expect(await canRead(other), isFalse);
      expect(await canRead(Client.guest()), isFalse);
      expect(
        (await Client.guest().send(
          'GET',
          '/storage/v1/object/public/vehicles/$path',
        )).ok,
        isFalse,
      );
      expect(
        (await other.upload('vehicles', '${owner.userId}/x.png')).ok,
        isFalse,
      );
      await other.send('DELETE', '/storage/v1/object/vehicles/$path');
      expect(await canRead(owner), isTrue);
    });

    test('only administrators change the catalogue', () async {
      final picture = '${uuid()}.png';
      expect((await customers.first.upload('avatars', picture)).ok, isTrue);
      expect((await customers.first.upload('avatars', 'x.png')).ok, isFalse);
      expect(
        (await Client.guest().upload('avatars', '${uuid()}.png')).ok,
        isFalse,
      );
      final stolen = await customers[1].send(
        'DELETE',
        '/storage/v1/object/avatars/$picture',
      );
      expect(stolen.ok, isFalse);
      expect((await customers.first.upload('catalog', 'a.png')).ok, isFalse);
      expect((await Client.guest().upload('catalog', 'b.png')).ok, isFalse);
      expect((await admin.upload('catalog', 'c.png')).ok, isTrue);
      expect(
        (await Client.guest().send(
          'GET',
          '/storage/v1/object/public/catalog/c.png',
        )).ok,
        isTrue,
      );
    });

    test('files that are not images are refused', () async {
      for (final type in ['text/html', 'image/svg+xml', 'application/pdf']) {
        final result = await admin.upload(
          'catalog',
          'file-${type.hashCode}',
          type: type,
        );
        expect(result.ok, isFalse, reason: type);
      }
    });
  });

  test('an ended session closes the panel at once', () async {
    final staff = await Client.signUp('07800000077', 'Staff');
    await server.insert('admin_users', {
      'user_id': staff.userId,
      'permissions': ['orders'],
    });
    await staff.passSecondFactor();
    expect((await staff.rpc('dashboard_summary', _today)).ok, isTrue);
    expect((await staff.rpc('report_daily', _today)).error, 'forbidden');
    final session = (await staff.rpc('my_sessions')).json as List;
    expect((session.single as Json)['is_current'], isTrue);
    await staff.rpc('end_my_sessions', {
      'p_id': (session.single as Json)['id'],
    });
    expect((await staff.rpc('dashboard_summary', _today)).error, 'forbidden');
  });
}

final _today = {'p_from': '2026-12-01', 'p_to': '2026-12-01'};
