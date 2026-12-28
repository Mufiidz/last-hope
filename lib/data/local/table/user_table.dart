part of '../app_database.dart';

@DataClassName('UserTable')
class Users extends Table {
  TextColumn get id => text()();
  TextColumn get username => text()();
  TextColumn get name => text().nullable()();
  DateTimeColumn get created => dateTime().withDefault(currentDateAndTime)();
  
  @override
  Set<Column<Object>>? get primaryKey => {id};
}