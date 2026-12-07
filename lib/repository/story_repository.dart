import 'package:injectable/injectable.dart';

import '../base/base_exception.dart';
import '../data/network/custom_apiclient.dart';
import '../data/network/story_apiclient.dart';
import '../data/storage/shared_pref_storage.dart';
import '../mapper/story_mapper.dart';
import '../model/request/story_request.dart';
import '../model/response/story_response.dart';
import '../model/story.dart';
import '../model/story_feed.dart';
import '../network/api_query_builder.dart';

abstract class StoryRepository {
  Future<List<StoryFeed>> getStories({int page});
  Future<Story> getStory(String storyId);
  Future<Story> postStory(StoryRequest body);
  Future<Story> updateStory(StoryRequest body);
  Future<void> deleteStory(String id);
}

@Injectable(as: StoryRepository)
class StoryRepositoryImpl implements StoryRepository {
  final StoryApiClient _apiClient;
  final SharedPrefStorage _prefStorage;
  final CustomApiClient _customApiClient;

  new(this._apiClient, this._prefStorage, this._customApiClient);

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
  Future<void> deleteStory(String id) => _apiClient.delete(id);

  @override
  Future<Story> postStory(StoryRequest body) async {
    try {
      final response = await _apiClient.create(body);
      final story = response.toStory();
      return story;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Story> updateStory(StoryRequest body) async {
    final id = body.id;
    if (id.isEmpty) throw ErrorException('Id cant be empty');
    try {
      final response = await _apiClient.update(id, body);
      final story = response.toStory();
      return story;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Story> getStory(String storyId) async {
    final query = ApiQueryBuilder()
        .expand(['attachments_via_storyId', 'creatorId'])
        .select([
          '*',
          'expand.attachments_via_storyId.content',
          'expand.attachments_via_storyId.description',
          'expand.attachments_via_storyId.id',
          'expand.creatorId.name',
          'expand.creatorId.username',
        ]);
    final response = await _apiClient.getItem(
      storyId,
      expand: query.expandParam,
      field: query.fieldParam,
    );
    return response.toStory();
  }
}
