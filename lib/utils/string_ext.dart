import 'default_value.dart';

extension StringExt on String? {
  String orEmpty() => this ?? emptyString();
  String orDefault([String? defaultValue]) =>
      this ?? defaultValue ?? emptyString();
  bool isNullOrEmpty() {
    final value = this;
    return value == null || value.isEmpty;
  }

  bool isNotBlank() {
    final value = this?.trim();
    return value != null && value.isNotEmpty;
  }

  bool isBlank() {
    final value = this?.trim();
    return value != null && value.isEmpty;
  }

  bool isValidUrl() {
    var value = this?.trim();
    value ??= emptyString();

    final uri = Uri.tryParse(value);

    return (uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty);
  }
}
