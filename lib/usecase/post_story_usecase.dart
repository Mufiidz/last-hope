import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../base/base_export.dart';
import '../mapper/story_mapper.dart';
import '../model/param/post_story_param.dart';
import '../model/request/post_story_request.dart';
import '../repository/story_repository.dart';
import '../utils/export_utils.dart';

@lazySingleton
class PostStoryUsecase extends BaseUseCase<String, PostStoryParam> {
  final StoryRepository _storyRepository;

  new(this._storyRepository);

  @override
  @protected
  Future<String> execute(PostStoryParam param) async {
    final fieldErrors = <String, String>{};
    final maxFileSizeBytes = 10.toMegaBytes();
    final content = param.story.content.trim();
    final attachments = param.pickedFiles;

    if (content.isEmpty) {
      fieldErrors['content'] = 'Cant be empty';
    }

    for (var i = 0; i < attachments.length; i++) {
      final attachment = attachments[i];
      if (attachment.size > maxFileSizeBytes) {
        fieldErrors['attachments_$i'] = 'Max file size is 5 MB';
      }
    }

    if (fieldErrors.isNotEmpty) {
      throw ValidationException(fieldErrors.values.first, fieldErrors);
    }

    final storyId = IdGenerator.create();

    final request = PostStoryRequest(
      story: param.story.toNewStory(storyId: storyId),
      pickedFiles: param.pickedFiles,
    );

    return _storyRepository.postStory(request);
  }
}
