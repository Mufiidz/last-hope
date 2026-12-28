part of '../app_database.dart';

@DataClassName('StoryTable')
class Stories extends Table {
  TextColumn get id => text()
      .nullable()
      .clientDefault(() => IdGenerator.create())
      .withLength(min: 15)();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get content => text().withLength(max: 500)();
  DateTimeColumn get created => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updated => dateTime().nullable()();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}
