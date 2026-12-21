import '../picked_file_item.dart';
import '../story.dart';

class PostStoryParam {
  final List<PickedFileItem> pickedFiles;
  final Story story;

  new({required this.story, this.pickedFiles = const []});
}
