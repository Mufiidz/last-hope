import '../../base/base_form_key.dart';

enum RegisterField implements FormKeyField {
  name,
  username,
  password,
  passwordConfirm;

  static RegisterField? fromString(String value) =>
      RegisterField.values.asNameMap()[value];

  @override
  String get key => this.name;
}
