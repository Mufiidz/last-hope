import 'package:dart_mappable/dart_mappable.dart';

import '../utils/export_utils.dart';

part 'user.mapper.dart';

@MappableClass()
class User with UserMappable {
  final String username;
  final String id;
  final DateTime? created;
  final String? name;

  const User({
    required this.id,
    this.created,
    this.name,
    this.username = kEmptyString,
  });

  const User.empty()
    : username = kEmptyString,
      id = kEmptyString,
      created = null,
      name = null;
}
