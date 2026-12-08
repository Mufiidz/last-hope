import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../base/base_export.dart';
import '../data/storage/key_storage.dart';
import '../data/storage/shared_pref_storage.dart';
import '../mapper/story_mapper.dart';
import '../model/param/post_story_param.dart';
import '../model/request/attachment_request.dart';
import '../model/request/batch_request.dart';
import '../model/story.dart';
import '../model/user.dart';
import '../repository/story_repository.dart';
import '../utils/export_utils.dart';
import '../utils/id_generator.dart';

@lazySingleton
class PostStoryUsecase extends BaseUseCase<String, PostStoryParam> {
  final StoryRepository _storyRepository;
  final SharedPrefStorage _sharedPrefStorage;

  new(this._storyRepository, this._sharedPrefStorage);

  @override
  @protected
  Future<String> execute(PostStoryParam param) async {
    final user = _sharedPrefStorage.getObject<User>(SharedPrefKey.user);
    final userId = user?.id;
    final storyId = IdGenerator.create();
    final pickedFiles = param.pickedFiles;

    if (userId == null || userId.isEmpty) {
      throw ErrorException('Empty userId');
    }

    final requests = List<ItemBatchRequest>.empty(growable: true)
      ..add(
        ItemBatchRequest(
          method: .post,
          url: _createEndpoint('stories'),
          body: param.story
              .copyWith(
                id: storyId,
                creator: CreatorStory(id: userId),
              )
              .toNewStory(isPublish: true),
        ),
      );

    // TODO: Need to reduce file size maybe
    if (pickedFiles.isNotEmpty) {
      final attachment = AttachmentRequest(
        storyId: storyId,
        pickedFiles: pickedFiles,
        userId: userId,
      );
      requests.add(
        ItemBatchRequest(
          method: .post,
          url: _createEndpoint('attachments'),
          body: attachment,
        ),
      );
    }
    final batchReq = BatchRequest(requests);

    AppLogger.debug(batchReq, tag: 'PostStoryUsecase');
    return _storyRepository.postStory(batchReq);
  }

  String _createEndpoint(String collection) =>
      '/api/collections/$collection/records';
}
