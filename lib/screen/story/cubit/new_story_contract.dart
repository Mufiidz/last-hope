part of 'new_story_cubit.dart';

@MappableClass()
class NewStoryState extends BaseState with NewStoryStateMappable {
  final List<PickedFileItem> pickedFiles;
  final String username;
  new({
    this.pickedFiles = const [],
    super.message,
    super.statusState,
    this.username = kEmptyString,
  });
}

sealed class NewStoryEffect implements BaseEffect {}

class ShowSnackBar extends NewStoryEffect {
  final String message;

  ShowSnackBar(this.message);
}

class NavigateHome extends NewStoryEffect {
  new();
}
