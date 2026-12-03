part of 'new_story_cubit.dart';

@MappableClass()
class NewStoryState extends BaseState with NewStoryStateMappable {
  new({super.message, super.statusState});
}

sealed class NewStoryEffect implements BaseEffect {
  
}