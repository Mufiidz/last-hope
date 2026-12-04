import 'package:dart_mappable/dart_mappable.dart';
import 'package:injectable/injectable.dart';

import '../../../base/base_export.dart';
import '../../../model/story.dart';
import '../../../usecase/post_story_usecase.dart';

part 'new_story_contract.dart';
part 'new_story_cubit.mapper.dart';

@injectable
class NewStoryCubit extends BaseCubit<NewStoryState, NewStoryEffect> {
  final PostStoryUsecase _postStoryUsecase;
  NewStoryCubit(this._postStoryUsecase) : super(NewStoryState());

  void submitStory(Story story) async {
    emit(state.copyWith(statusState: StatusState.loading));

    final result = await _postStoryUsecase.safeExecute(story);

    final newState = result.when(
      success: (value) => state.copyWith(statusState: .success),
      error: (error) => state.copyWith(message: error.message, statusState: .failure),
    );
    emit(newState);
  }
}
