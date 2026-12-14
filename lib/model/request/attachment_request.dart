import 'package:dart_mappable/dart_mappable.dart';

import '../base_data.dart';

part 'attachment_request.mapper.dart';

@MappableClass(ignoreNull: true, includeTypeId: false)
class AttachmentRequest extends BaseData with AttachmentRequestMappable {
  final String storyId;
  final String? description;
  final String? userId;

  new({
    required this.storyId,
    super.id,
    super.updated,
    super.created,
    this.description,
    this.userId,
  });
}
