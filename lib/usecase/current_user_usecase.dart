import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../base/base_export.dart';
import '../data/storage/key_storage.dart';
import '../data/storage/shared_pref_storage.dart';
import '../model/user.dart';
import '../network/network_exception.dart';

@lazySingleton
class CurrentUserUsecase extends BaseUseCase<User, NoParam> {
  final SharedPrefStorage _sharedPref;

  new(this._sharedPref);

  @override
  @protected
  Future<User> execute(NoParam param) async {
    final user = _sharedPref.getObject<User>(SharedPrefKey.user);
    if (user == null) {
      throw SessionExpiredException('');
    }
    return user;
  }
}
