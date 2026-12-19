import 'package:dart_mappable/dart_mappable.dart';
import 'package:file_picker/file_picker.dart';
import 'package:injectable/injectable.dart';

import '../../../base/base_export.dart';
import '../../../model/param/file_picker_param.dart';
import '../../../model/param/post_story_param.dart';
import '../../../model/picked_file_item.dart';
import '../../../model/story.dart';
import '../../../usecase/current_user_usecase.dart';
import '../../../usecase/pick_attachment_usecase.dart';
import '../../../usecase/post_story_usecase.dart';
import '../../../utils/default_value.dart';

part 'new_story_contract.dart';
part 'new_story_cubit.mapper.dart';

@injectable
class NewStoryCubit extends BaseCubit<NewStoryState, NewStoryEffect> {
  final PostStoryUsecase _postStoryUseCase;
  final PickAttachmentUsecase _pickAttachmentUseCase;
  final CurrentUserUsecase _currentUserUseCase;

  NewStoryCubit(
    this._postStoryUseCase,
    this._pickAttachmentUseCase,
    this._currentUserUseCase,
  ) : super(NewStoryState()) {
    _init();
  }

  void _init() async {
    final result = await _currentUserUseCase.safeExecute(const NoParam());
    final newState = result.when(
      success: (value) => state.copyWith(username: value.username),
      error: (error) => state,
    );
    emit(newState);
  }

  void submitStory(Story story) async {
    emit(state.copyWith(statusState: StatusState.loading));

    final param = PostStoryParam(story: story, pickedFiles: state.pickedFiles);

    final result = await _postStoryUseCase.safeExecute(param);

    final newState = result.when(
      success: (value) => state.copyWith(statusState: .success),
      error: (error) {
        if (error is ValidationException) {
          return state.copyWith(
            message: error.errorMessages.values.join(','),
            statusState: .failure,
          );
        } else {
          return state.copyWith(message: error.message, statusState: .failure);
        }
      },
    );
    emit(newState);
  }

  void pickImage() async {
    emit(state.copyWith(statusState: StatusState.loading));

    final result = await _pickAttachmentUseCase.safeExecute(
      FilePickerParam(type: .multiple, fileType: FileType.image),
    );

    final newState = result.when(
      success: (values) =>
          state.copyWith(statusState: .idle, pickedFiles: values),
      error: (error) =>
          state.copyWith(statusState: .failure, message: error.message),
    );

    emit(newState);
  }
}
