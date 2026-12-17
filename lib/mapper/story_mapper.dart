import '../env.dart';
import '../model/response/story_response.dart';
import '../model/story.dart';
import '../model/story_feed.dart';

extension StoryMapper on StoryResponse {
  Story toStory() => Story(
    content: content,
    id: id,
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
