import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../base/base_export.dart';
import '../mapper/story_mapper.dart';
import '../model/param/post_story_param.dart';
import '../model/request/attachment_request.dart';
import '../model/story.dart';
import '../repository/attachment_repository.dart';
import '../repository/story_repository.dart';

@lazySingleton
class PostStoryUsecase extends BaseUseCase<Story, PostStoryParam> {
  final StoryRepository _storyRepository;
  final AttachmentRepository _attachmentRepository;

  new(this._storyRepository, this._attachmentRepository);

  @override
  @protected
  Future<Story> execute(PostStoryParam param) async {
    final attachments = param.pickedFiles;
    // Post Story
    final storyBody = param.story.toNewStory(isPublish: attachments.isEmpty);

    final newStory = await _storyRepository.postStory(storyBody);

    if (attachments.isEmpty) return newStory;

    // Post Attachment
    final attachmentReq = AttachmentRequest(
      pickedFiles: attachments,
      storyId: newStory.id,
    );
    await _attachmentRepository.postAttachment(attachmentReq);

    // Update Story
    final updateStory = newStory.toUpdateStory(isPublish: true);
    return _storyRepository.updateStory(updateStory);
  }
}
