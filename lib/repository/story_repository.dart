import 'package:dart_mappable/dart_mappable.dart';
import 'package:injectable/injectable.dart';

import '../base/base_exception.dart';
import '../data/network/batch_apiclient.dart';
import '../data/network/custom_apiclient.dart';
import '../data/network/story_apiclient.dart';
import '../data/storage/key_storage.dart';
import '../data/storage/shared_pref_storage.dart';
import '../mapper/story_mapper.dart';
import '../model/request/attachment_request.dart';
import '../model/request/post_story_request.dart';
import '../model/request/story_request.dart';
import '../model/response/story_response.dart';
import '../model/story.dart';
import '../model/story_feed.dart';
import '../model/user.dart';
import '../network/api_query_builder.dart';
import '../network/batch_builder.dart';
import '../network/network_exception.dart';
import '../utils/export_utils.dart';

abstract class StoryRepository {
  Future<List<StoryFeed>> getStories({int page});
  Future<StoryFeed> getStory(String storyId);
  Future<String> postStory(PostStoryRequest request);
  Future<Story> updateStory(StoryRequest body);
  Future<void> deleteStory(String id);
}

@Injectable(as: StoryRepository)
class StoryRepositoryImpl implements StoryRepository {
  final StoryApiClient _apiClient;
  final BatchApiClient _batchApiClient;
  final SharedPrefStorage _sharedPrefStorage;
  final CustomApiClient _customApiClient;

  new(
    this._apiClient,
    this._batchApiClient,
    this._sharedPrefStorage,
    this._customApiClient,
  );

  @override
  Future<List<StoryFeed>> getStories({int page = 1}) async {
    final query = ApiQueryBuilder().orderByDesc('created');
    final response = await _customApiClient.getItems<StoryResponse>(
      CollectionType.feeds.name,
      page: page,
      perPage: 10,
      sort: query.sortParam,
    );

    final stories = response.items.map((e) => e.toFeedStory()).toList();
    return stories;
  }

  @override
  Future<String> postStory(PostStoryRequest request) async {
    // TODO : Handle error validation
    final currentUserId = getUserId();
    final story = request.story.copyWith(userId: currentUserId);
    final storyId = story.id ?? IdGenerator.create();
    final attachments = request.pickedFiles
        .map(
          (e) => e.copyWith(
            name: AttachmentGenerator.fileNameStory(storyId, e.name),
          ),
        )
        .toList();

    final batchBuilder = BatchBuilder().add(.post, body: story);

    if (attachments.isNotEmpty) {
      for (final attachment in attachments) {
        await batchBuilder.attachment(
          .post,
          AttachmentRequest(storyId: storyId, userId: currentUserId),
          attachment,
        );
      }
    }

    batchBuilder.build();

    await _batchApiClient.batchWithFile(batchBuilder.formData);
    return 'Success added story';
  }

  @override
  Future<void> deleteStory(String id) => _apiClient.delete(id);

  @override
  Future<Story> updateStory(StoryRequest body) async {
    final id = body.getId();
    if (id.isEmpty) throw ErrorException('Id cant be empty');
    final response = await _apiClient.update(id, body);
    final story = response.toStory();
    return story;
  }

  String getUserId() {
    final rawUserId = _sharedPrefStorage
        .getObject<User>(SharedPrefKey.user)
        ?.id;

    if (rawUserId == null || rawUserId.isEmpty) {
      throw SessionExpiredException('User session is invalid or empty userId');
    }
    return rawUserId;
  }

  @override
  Future<StoryFeed> getStory(String storyId) async {
    if (storyId.isEmpty) throw ErrorException('Id cant be empty');
    final response = await _customApiClient.getItem<StoryResponse>(
      CollectionType.feeds.name,
      id: storyId,
    );
    return response.toFeedStory();
  }
}
