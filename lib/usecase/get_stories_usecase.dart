import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../base/base_usecase.dart';
import '../model/story_feed.dart';
import '../repository/story_repository.dart';

@lazySingleton
class GetStoriesUsecase extends BaseUseCase<List<StoryFeed>, int> {
  final StoryRepository _repository;

  new(this._repository);

  @protected
  @override
  Future<List<StoryFeed>> execute(int param) {
    if (param <= 0) {
      param = 1;
    }
    return _repository.getStories(page: param);
  }
}
