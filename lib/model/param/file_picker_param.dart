import 'package:file_picker/file_picker.dart';

enum PickedFileType { single, multiple }

class FilePickerParam {
  final PickedFileType type;
  final FileType fileType;
  final int? maxSize;

  new({this.type = .single, this.fileType = FileType.any, this.maxSize});

  @override
  String toString() =>
      'FilePickerParam(type: $type, fileType: $fileType, maxSize: $maxSize)';
}
