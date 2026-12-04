import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../data/network/attachment_apiclient.dart';
import '../mapper/attachment_mapper.dart';
import '../model/attachment.dart';
import '../model/request/attachment_request.dart';
import '../utils/export_utils.dart';

abstract class AttachmentRepository {
  Future<Attachment> postAttachment(AttachmentRequest request);
}

@Injectable(as: AttachmentRepository)
class AttachmentRepositoryImpl implements AttachmentRepository {
  final AttachmentApiClient _apiClient;

  new(this._apiClient);

  @override
  Future<Attachment> postAttachment(AttachmentRequest request) async {
    // TODO : Currently only one attachment to posting this for testing purpose
    final pickedFile = request.pickedFiles.first;
    final mapRequest = Map<String, dynamic>.from(request.toMap());
    mapRequest['content'] = await MultipartFile.fromFile(
      pickedFile.path,
      filename: pickedFile.name,
      // contentType: DioMediaType.parse(mediaType)
    );
    mapRequest.removeWhere((key, value) => value == null);

    AppLogger.debug(mapRequest, tag: 'postAttachment');

    final response = await _apiClient.create(mapRequest);
    return response.toAttachment();
  }
}
