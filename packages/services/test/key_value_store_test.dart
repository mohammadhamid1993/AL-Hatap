import 'package:flutter_test/flutter_test.dart';
import 'package:services/services.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  test('values survive reopening the store', () async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();

    final first = await SharedPreferencesStore.open();
    expect(first.getString('key'), isNull);
    await first.setString('key', 'value');

    final second = await SharedPreferencesStore.open();
    expect(second.getString('key'), 'value');
  });
}
