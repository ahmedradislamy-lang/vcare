import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vcare/core/utils/cache_helper.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await CacheHelper.init();
  });

  test('saves, reads and removes a token', () async {
    await CacheHelper.saveData(key: 'token', value: 'abc123');

    expect(CacheHelper.getData(key: 'token'), 'abc123');

    await CacheHelper.removeData(key: 'token');

    expect(CacheHelper.getData(key: 'token'), isNull);
  });

  test('reports failure for a value type it cannot store', () async {
    expect(await CacheHelper.saveData(key: 'list', value: <int>[1, 2]), isFalse);
  });
}
