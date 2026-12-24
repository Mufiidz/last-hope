import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../data/network/attachment_apiclient.dart';
import '../data/storage/key_storage.dart';
import '../data/storage/shared_pref_storage.dart';
import '../mapper/attachment_mapper.dart';
import '../model/attachment.dart';
import '../model/picked_file_item.dart';
import '../model/request/attachment_request.dart';
import '../model/user.dart';
import '../utils/export_utils.dart';

abstract class AttachmentRepository {
  Future<Attachment> postAttachment(
    AttachmentRequest request,
    List<PickedFileItem> pickedFiles,
  );
}

@Injectable(as: AttachmentRepository)
class AttachmentRepositoryImpl implements AttachmentRepository {
  final AttachmentApiClient _apiClient;
  final SharedPrefStorage _prefStorage;

  new(this._apiClient, this._prefStorage);

  @override
  Future<Attachment> postAttachment(
    AttachmentRequest request,
    List<PickedFileItem> pickedFiles,
  ) async {
    final user = _prefStorage.getObject<User>(SharedPrefKey.user);
    final currentUId = user?.id;

    final pickedFile = pickedFiles.first;
    request = request.copyWith(userId: currentUId);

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
