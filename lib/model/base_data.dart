import 'package:dart_mappable/dart_mappable.dart';

import '../utils/export_utils.dart';

part 'base_data.mapper.dart';

class EmptyStringToNullHook extends MappingHook {
  const new();

  @override
  Object? beforeDecode(Object? value) =>
      value is String && value.trim().isEmpty ? null : value;
}

@MappableClass()
class BaseData with BaseDataMappable {
  final String? id;
  @MappableField(hook: EmptyStringToNullHook())
  final DateTime? created;
  @MappableField(hook: EmptyStringToNullHook())
  final DateTime? updated;

  new({this.id, this.created, this.updated});

  String getId() => id.orEmpty();
}
