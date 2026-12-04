import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../base/base_export.dart';
import '../model/param/file_picker_param.dart';
import '../model/picked_file_item.dart';
import '../screen/services/file_picker_service.dart';
import '../utils/export_utils.dart';

@lazySingleton
class PickAttachmentUsecase
    extends BaseUseCase<List<PickedFileItem>, FilePickerParam> {
  final FilePickerService _filePickerService;

  new(this._filePickerService);

  @override
  @protected
  Future<List<PickedFileItem>> execute(FilePickerParam param) async {
    final results = await switch (param.type) {
      PickedFileType.single => () async {
        final result = await _filePickerService.pickFile(
          fileType: param.fileType,
        );
        return result == null ? List<PickedFileItem>.empty() : [result];
      }(),
      PickedFileType.multiple => _filePickerService.pickFiles(
        fileType: param.fileType,
      ),
    };
    final maxBytes = param.maxSize.toMegaBytes();

    if (maxBytes <= 0) return results;

    return results.where((file) => file.size <= maxBytes).toList();
  }
}
