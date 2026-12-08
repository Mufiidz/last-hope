import 'package:dart_mappable/dart_mappable.dart';

import '../base_data.dart';
import '../picked_file_item.dart';

part 'attachment_request.mapper.dart';

@MappableClass(ignoreNull: true, includeTypeId: false)
class AttachmentRequest extends BaseData with AttachmentRequestMappable {
  @MappableField(hook: _SkipFieldHook())
  final List<PickedFileItem> pickedFiles;
  final String storyId;
  final String? description;
  final String? userId;

  new({
    required this.storyId,
    required this.pickedFiles,
    super.id,
    super.updated,
    super.created,
    this.description,
    this.userId,
  });
}

class _SkipFieldHook extends MappingHook {
  const _SkipFieldHook();

  @override
  Object? beforeEncode(Object? value) => null;
}
