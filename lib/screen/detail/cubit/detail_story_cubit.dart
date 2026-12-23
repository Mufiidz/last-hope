import 'package:dart_mappable/dart_mappable.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../../base/base_export.dart';
import '../../../model/base_story.dart';
import '../../../usecase/detail_story_usecase.dart';

part 'detail_story_contract.dart';
part 'detail_story_cubit.mapper.dart';

@injectable
class DetailStoryCubit extends BaseCubit<DetailStoryState, DetailStoryEffect> {
  final GetDetailStoryUseCase _detailStoryUseCase;

  DetailStoryCubit(this._detailStoryUseCase) : super(DetailStoryState());

  BaseStory? _localStory;

  void init(String storyId, BaseStory? story) {
    _localStory = story;
    getDetailStory(storyId);
  }

  void getDetailStory(String id) async {
    emit(state.copyWith(statusStateScreen: .loading));

    final result = await _detailStoryUseCase.safeExecute(id);

    final newState = result.when(
      success: (value) =>
          state.copyWith(story: value, statusStateScreen: .idle),
      error: (error) {
        if (_localStory != null) {
          return state.copyWith(story: _localStory, statusStateScreen: .idle);
        } else {
          return state.copyWith(
            statusStateScreen: .failure,
            message: kDebugMode ? error.message : 'Cant load data.',
          );
        }
      },
    );

    emit(newState);
  }
}
