import 'package:test/test.dart';

import 'support.dart';

/// The apps show changes made elsewhere by themselves. They must hear about
/// everything on their pages, and only about what the person may see.
void main() {
  // The same as in apps/customer_app/lib/state.dart.
  const tables = [
    'bookings',
    'orders',
    'notifications',
    'service_records',
    'loyalty_accounts',
    'loyalty_rewards',
    'oil_reminders',
    'reviews',
    'products',
    'services',
    'banners',
  ];

  test('changes reach whoever may see them, and nobody else', () async {
    final server = Client.server();
    final mine = await Client.signUp('07811111111', 'Mine');
    final other = await Client.signUp('07811111112', 'Other');
    final heardByMe = <String>[];
    final heardByOther = <String>[];
    (await mine.watch(tables)).listen(heardByMe.add);
    (await other.watch(tables)).listen(heardByOther.add);

    // A notification for one person, then a service that everybody sees.
    final answer = await mine.rpc('send_test_push');
    expect(answer.ok, isTrue, reason: answer.body);
    final category = (await server.select(
      'service_categories?code=eq.oil_change',
    )).single['id'];
    await server.insert('services', {
      'category_id': category,
      'name_ar': 'مباشر',
      'price': 1000,
      'duration_minutes': 30,
    });

    for (var i = 0; i < 50 && !heardByOther.contains('services'); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    await Future<void>.delayed(const Duration(seconds: 1));
    expect(heardByMe, containsAll(['notifications', 'services']));
    expect(heardByOther, contains('services'));
    expect(heardByOther, isNot(contains('notifications')));
  });
}
