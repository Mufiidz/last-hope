import 'package:injectable/injectable.dart';

import '../data/local/app_database.dart';
import '../data/local/dao/stories_dao.dart';
import '../data/local/dao/users_dao.dart';

@module
abstract class LocalModule {
  @singleton
  AppDatabase provideAppDatabase() => AppDatabase();
  
  @lazySingleton
  UsersDao provideUsersDao(AppDatabase db) => UsersDao(db);
  
  @lazySingleton
  StoriesDao provideStoriesDao(AppDatabase db) => StoriesDao(db);
}
