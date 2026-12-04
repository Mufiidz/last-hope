import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:injectable/injectable.dart';

import '../../model/picked_file_item.dart';

abstract class FilePickerService {
  Future<PickedFileItem?> pickFile({FileType fileType});
  Future<List<PickedFileItem>> pickFiles({FileType fileType});
}

@LazySingleton(as: FilePickerService)
class FilePickerServiceImpl implements FilePickerService {
  final FilePickerPlatform _filePicker;

  new(this._filePicker);

  @override
  Future<PickedFileItem?> pickFile({FileType fileType = FileType.any}) async {
    final result = await _filePicker.pickFile(type: fileType);

    if (result == null) return null;

    final path = result.path;
    if (path == null || path.isEmpty) return null;

    final fileSize =
        result.lengthSync() ??
        await result.length() ??
        await File(path).length();

    return PickedFileItem(name: result.name, path: path, size: fileSize);
  }

  @override
  Future<List<PickedFileItem>> pickFiles({
    FileType fileType = FileType.any,
  }) async {
    final results = await _filePicker.pickFiles(type: fileType);
    final pickedFiles = <PickedFileItem>[];

    for (final result in results) {
      final path = result.path;
      if (path == null || path.isEmpty) continue;

      final fileSize =
          result.lengthSync() ??
          await result.length() ??
          await File(path).length();

      pickedFiles.add(
        PickedFileItem(name: result.name, path: path, size: fileSize),
      );
    }
    return pickedFiles;
  }
}
