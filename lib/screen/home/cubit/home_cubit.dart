import 'package:dart_mappable/dart_mappable.dart';
import 'package:injectable/injectable.dart';

import '../../../base/base_export.dart';
import '../../../model/story_feed.dart';
import '../../../usecase/current_user_usecase.dart';
import '../../../usecase/get_stories_usecase.dart';
import '../../../utils/export_utils.dart';

part 'home_state.dart';
part 'home_cubit.mapper.dart';

@injectable
class HomeCubit extends BaseCubit<HomeState, HomeEffect> {
  final GetStoriesUsecase _storiesUsecase;
  final CurrentUserUsecase _currentUserUseCase;

  HomeCubit(this._storiesUsecase, this._currentUserUseCase)
    : super(HomeState()) {
    _getCurrentUser();
  }

  void getStories([int? page]) async {
    emit(state.copyWith(statusStateScreen: StatusStateScreen.loading));

    final result = await _storiesUsecase.safeExecute(page.orZero());

    final newState = result.when(
      success: (value) => state.copyWith(
        statusStateScreen: StatusStateScreen.idle,
        stories: value,
      ),
      error: (error) => state.copyWith(
        statusStateScreen: StatusStateScreen.failure,
        message: error.message,
      ),
    );

    emit(newState);
  }

  void _getCurrentUser() async {
    final result = await _currentUserUseCase.safeExecute(const NoParam());

    final newState = result.when(
      success: (value) => state.copyWith(username: value.username),
      error: (error) => state,
    );

    emit(newState);
  }
}
