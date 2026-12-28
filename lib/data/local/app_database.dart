import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

import '../../../utils/export_utils.dart';
import 'dao/stories_dao.dart';
import 'dao/users_dao.dart';

part 'app_database.g.dart';
part 'table/story_table.dart';
part 'table/user_table.dart';

@DriftDatabase(tables: [Users, Stories], daos: [UsersDao, StoriesDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  static QueryExecutor _openConnection() => driftDatabase(name: 'zstories_db');

  @override
  int get schemaVersion => 1;
  
  @disposeMethod
  void dispose() async {
    await close();
  }
}
