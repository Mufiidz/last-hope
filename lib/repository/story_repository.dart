import 'package:injectable/injectable.dart';

import '../base/base_exception.dart';
import '../data/network/custom_apiclient.dart';
import '../data/network/apiclient_name.dart';
import '../data/storage/shared_pref_storage.dart';
import '../mapper/story_mapper.dart';
import '../model/request/story_request.dart';
import '../model/response/story_response.dart';
import '../model/story.dart';
import '../model/story_feed.dart';
import '../network/api_query_builder.dart';

abstract class StoryRepository {
  Future<List<StoryFeed>> getStories({int page});
  Future<Story> postStory(StoryRequest body);
  Future<Story> updateStory(StoryRequest body);
  Future<void> deleteStory(String id);
}

@Injectable(as: StoryRepository)
class StoryRepositoryImpl implements StoryRepository {
  final StoryApiClient<StoryRequest, StoryResponse> _apiClient;
  final SharedPrefStorage _prefStorage;
  final CustomApiClient _customApiClient;

  new(@Named(ApiClientNames.story) this._apiClient, this._prefStorage, this._customApiClient);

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
    // TODO: Get USER ID
    final currentUId = "";
    body = body.copyWith(creatorId: currentUId);
    final response = await _apiClient.create(body);
    final story = response.toStory();
    return story;
  }

  @override
  Future<Story> updateStory(StoryRequest body) async {
    final id = body.id;
    if (id.isEmpty) throw ErrorException('Id cant be empty');
    final response = await _apiClient.update(id, body);
    final story = response.toStory();
    return story;
  }
}
