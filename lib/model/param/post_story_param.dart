import '../picked_file_item.dart';
import '../story.dart';

class PostStoryParam {
  final List<PickedFileItem> pickedFiles;
  final Story story;

  new(this.pickedFiles, this.story);
}