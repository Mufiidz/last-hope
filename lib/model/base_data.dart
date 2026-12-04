import '../utils/string_ext.dart';

abstract class BaseData {
  final String? id;
  final DateTime? updated;
  final DateTime? created;

  new({this.id, this.updated, this.created});

  String getId() => id.orEmpty();
}
