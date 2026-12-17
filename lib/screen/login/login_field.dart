import '../../base/base_form_key.dart';

enum LoginField implements FormKeyField {
  identity,
  password;

  static LoginField? fromString(String value) =>
      LoginField.values.asNameMap()[value];

  @override
  String get key => name;
}
