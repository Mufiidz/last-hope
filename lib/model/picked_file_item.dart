import 'package:dart_mappable/dart_mappable.dart';

import '../utils/export_utils.dart';

part 'picked_file_item.mapper.dart';

@MappableClass(
  generateMethods:
      GenerateMethods.stringify | GenerateMethods.equals | GenerateMethods.copy,
)
class PickedFileItem with PickedFileItemMappable {
  final String name;
  final String path;
  final int size;

  new({required this.name, required this.path, required this.size});

  PickedFileItem.empty()
    : name = kEmptyString,
      path = kEmptyString,
      size = zeroInt();
}
