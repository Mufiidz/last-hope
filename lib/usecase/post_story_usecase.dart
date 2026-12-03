import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../base/base_export.dart';
import '../mapper/story_mapper.dart';
import '../model/story.dart';
import '../repository/attachment_repository.dart';
import '../repository/story_repository.dart';

@lazySingleton
class PostStoryUsecase extends BaseUseCase<Story, Story> {
  final StoryRepository _storyRepository;
  final AttachmentRepository _attachmentRepository;

  new(this._storyRepository, this._attachmentRepository);

  @override
  @protected
  Future<Story> execute(Story param) async {
    final attachments = param.attachments;
    // Post Story
    final storyBody = param.toNewStory(isPublish: param.attachments.isEmpty);
    
    if (attachments.isEmpty) return _storyRepository.postStory(storyBody);

    final newStory = await _storyRepository.postStory(storyBody);
    final storyId = newStory.id;
    // Post Attachment
    if (param.attachments.isNotEmpty) {
      final attachmentResponse = await _attachmentRepository.postAttachment();
    }
    // Update Story
    final updateStory = newStory.toUpdateStory(isPublish: true);
    return _storyRepository.updateStory(updateStory);
  }
}
