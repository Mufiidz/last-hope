import 'package:injectable/injectable.dart';

import '../data/network/apiclient_name.dart';
import '../model/request/story_request.dart';
import '../model/response/story_response.dart';

abstract class AttachmentRepository {
  Future<List> getAttachments({int page});
  Future postAttachment();
  Future updateAttachment();
  Future<void> deleteAttachment(String id);
}

@Injectable(as: AttachmentRepository)
class AttachmentRepositoryImpl implements AttachmentRepository {
  final AttachmentApiClient<StoryRequest, StoryResponse> _apiClient;

  new(@Named(ApiClientNames.attachment) this._apiClient);

  @override
  Future<void> deleteAttachment(String id) {
    // TODO: implement deleteAttachment
    throw UnimplementedError();
  }

  @override
  Future<List<dynamic>> getAttachments({int page = 1}) {
    // TODO: implement getAttachments
    throw UnimplementedError();
  }

  @override
  Future<dynamic> postAttachment() {
    // TODO: implement postAttachment
    throw UnimplementedError();
  }

  @override
  Future<dynamic> updateAttachment() {
    // TODO: implement updateAttachment
    throw UnimplementedError();
  }
}
