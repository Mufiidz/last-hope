import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../base/base_export.dart';
import '../mapper/story_mapper.dart';
import '../model/param/post_story_param.dart';
import '../model/request/post_story_request.dart';
import '../repository/story_repository.dart';
import '../utils/generator/id_generator.dart';

@lazySingleton
class PostStoryUsecase extends BaseUseCase<String, PostStoryParam> {
  final StoryRepository _storyRepository;

  new(this._storyRepository);

  @override
  @protected
  Future<String> execute(PostStoryParam param) async {
    final storyId = IdGenerator.create();

    final request = PostStoryRequest(
      story: param.story.toNewStory(storyId: storyId),
      pickedFiles: param.pickedFiles,
    );

    return _storyRepository.postStory(request);
  }
}
