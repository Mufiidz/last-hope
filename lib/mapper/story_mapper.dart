import '../env.dart';
import '../model/request/story_request.dart';
import '../model/response/story_response.dart';
import '../model/story.dart';
import '../model/story_feed.dart';

extension StoryResponseMapper on StoryResponse {
  Story toStory() => Story(
    content: content,
    id: getId(),
    // creator: CreatorStory(
    //   id: creatorId,
    //   username: expand?.creator.username ?? kEmptyString,
    //   name: expand?.creator.name ?? kEmptyString,
    // ),
    // attachments:
    //     expand?.attachmentsViaStoryId
    //         .map(
    //           (e) => Attachment(
    //             id: e.id,
    //             content: e.content,
    //             description: e.description,
    //           ),
    //         )
    //         .toList() ??
    //     emptyList(),
    //     createdAt: created
  );
  StoryFeed toFeedStory() => StoryFeed(
    id: id,
    content: content,
    replyCount: replyCount,
    likesCount: likesCount,
    author: author,
    attachments: attachments
        .map((e) => e.replaceAll(r'${BASE_URL}', Env.baseUrl))
        .toList(),
    createdAt: created,
  );
}

extension StoryMapper on Story {
  StoryRequest toNewStory({bool isPublish = false}) => StoryRequest(
    id: id,
    isPublish: isPublish,
    content: content,
    creatorId: creator.id,
  );
  StoryRequest toUpdateStory({bool isPublish = false, String? newContent}) =>
      StoryRequest(
        id: id,
        content: newContent ?? content,
        isPublish: isPublish,
        creatorId: creator.id,
      );
}
