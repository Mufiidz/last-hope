import '../model/attachment.dart';
import '../model/response/attachment_response.dart';
import '../utils/export_utils.dart';

extension AttachmentResponseMapper on AttachmentResponse {
  Attachment toAttachment() =>
      Attachment(id: id.orEmpty(), content: content, description: description);
}
