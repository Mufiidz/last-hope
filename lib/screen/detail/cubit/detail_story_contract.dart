part of 'detail_story_cubit.dart';

@MappableClass(
  generateMethods:
      GenerateMethods.stringify | GenerateMethods.equals | GenerateMethods.copy,
)
class DetailStoryState extends BaseState with DetailStoryStateMappable {
  final BaseStory? story;

  new({this.story, super.message, super.statusStateScreen, super.statusState});
}

sealed class DetailStoryEffect implements BaseEffect {}
