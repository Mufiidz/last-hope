import '../../base/base_form_key.dart';

enum NewStoryField implements FormKeyField {
  content;

  @override
  String get key => name;
}
