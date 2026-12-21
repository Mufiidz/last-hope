import 'package:path/path.dart' as p;

import '../export_utils.dart';

abstract class AttachmentGenerator {
  static String fileNameStory(String storyId, String originalFilename) {
    final timestamp = DateTime.now().format();
    final ext = p.extension(originalFilename).toLowerCase();
    return 'story_${storyId}_$timestamp$ext';
  }
}
