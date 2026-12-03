import 'api_client.dart';

abstract class ApiClientNames {
  static const story = 'storyApiClient';
  static const attachment = 'attachmentApiClient';
}

typedef StoryApiClient<REQUEST, RESPONSE> = ApiClient<REQUEST, RESPONSE>;
typedef AttachmentApiClient<REQUEST, RESPONSE> = ApiClient<REQUEST, RESPONSE>;
