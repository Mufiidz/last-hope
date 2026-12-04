import 'package:dart_mappable/dart_mappable.dart';

import '../base_data.dart';
import '../picked_file_item.dart';

part 'attachment_request.mapper.dart';

@MappableClass()
class AttachmentRequest extends BaseData with AttachmentRequestMappable {
  @MappableField(hook: _SkipFieldHook())
  final List<PickedFileItem> pickedFiles;
  final String storyId;

  new({
    required this.storyId,
    required this.pickedFiles,
    super.id,
    super.updated,
    super.created,
  });
}

class _SkipFieldHook extends MappingHook {
  const _SkipFieldHook();

  @override
  Object? beforeEncode(Object? value) => null;
}
