import 'package:injectable/injectable.dart';

import '../base/base_exception.dart';
import '../data/network/custom_apiclient.dart';
import '../data/network/apiclient_name.dart';
import '../data/storage/key_storage.dart';
import '../data/storage/shared_pref_storage.dart';
import '../mapper/story_mapper.dart';
import '../model/request/story_request.dart';
import '../model/response/story_response.dart';
import '../model/story.dart';
import '../model/story_feed.dart';
import '../model/user.dart';
import '../network/api_query_builder.dart';
import '../utils/export_utils.dart';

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
    final user = _prefStorage.getObject<User>(SharedPrefKey.user);
    final currentUId = user?.id;

    AppLogger.debug(currentUId, tag: 'User Id');

    if (currentUId.isNullOrEmpty()) {
      throw ErrorException('User Id cant be empty');
    }

    body = body.copyWith(creatorId: currentUId, id: null);
    AppLogger.debug(body, tag: 'body');
    final response = await _apiClient.create(body);
    final story = response.toStory();
    return story;
  }

  @override
  Future<Story> updateStory(StoryRequest body) async {
    final id = body.getId();
    if (id.isEmpty) throw ErrorException('Id cant be empty');
    final response = await _apiClient.update(id, body);
    final story = response.toStory();
    return story;
  }
}
