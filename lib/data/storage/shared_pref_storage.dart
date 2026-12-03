import 'package:dart_mappable/dart_mappable.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../base/base_export.dart';
import 'key_storage.dart';

@lazySingleton
class SharedPrefStorage implements BaseStorage {
  final SharedPreferencesWithCache _sharedPreferences;

  new(this._sharedPreferences);

  @override
  Future<String?> getString(BaseStorageKey key) async =>
      _sharedPreferences.getString(key.name);

  @override
  Future<void> setString(BaseStorageKey key, String value) =>
      _sharedPreferences.setString(key.name, value);

  Future<void> setObject<T>(BaseStorageKey key, T value) {
    final encodedData = MapperContainer.globals.toJson<T>(value);
    return _sharedPreferences.setString(key.name, encodedData);
  }

  Future<T?> getObject<T>(BaseStorageKey key) async {
    final jsonData = _sharedPreferences.getString(key.name);
    if (jsonData == null) return null;
    return MapperContainer.globals.fromJson<T>(jsonData);
  }

  @override
  Future<void> clear() async {
    const preservedKeys = {SharedPrefKey.theme};
    final futures = [
      for (final key in SharedPrefKey.values)
        if (!preservedKeys.contains(key)) remove(key),
    ];
    await Future.wait(futures);
  }

  @override
  Future<void> remove(BaseStorageKey key) =>
      _sharedPreferences.remove(key.name);
}
