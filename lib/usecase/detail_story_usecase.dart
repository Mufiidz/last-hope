import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

import '../base/base_export.dart';
import '../model/story_feed.dart';
import '../repository/story_repository.dart';

@lazySingleton
class GetDetailStoryUseCase extends BaseUseCase<StoryFeed, String> {
  final StoryRepository _repository;

  new(this._repository);

  @protected
  @override
  Future<StoryFeed> execute(String param) {
    if (param.isEmpty) throw ErrorException('Story ID cant be empty');
    return _repository.getStory(param);
  }
}
