part of 'home_cubit.dart';

@MappableClass()
class HomeState extends BaseState with HomeStateMappable {
  final List<StoryFeed> stories;
  final String? username;
  new({
    super.message,
    super.statusStateScreen,
    super.statusState,
    this.stories = const [],
    this.username,
  });
}

sealed class HomeEffect implements BaseEffect {}
