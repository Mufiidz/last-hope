import 'package:injectable/injectable.dart';

import '../base/base_exception.dart';
import '../data/network/apiclient_name.dart';
import '../data/storage/key_storage.dart';
import '../data/storage/shared_pref_storage.dart';
import '../mapper/story_mapper.dart';
import '../model/request/story_request.dart';
import '../model/response/story_response.dart';
import '../model/story.dart';
import '../model/user.dart';
import '../network/api_query_builder.dart';
import '../utils/export_utils.dart';

abstract class StoryRepository {
  Future<List<Story>> getStories({int page});
  Future<Story> postStory(StoryRequest body);
  Future<Story> updateStory(StoryRequest body);
  Future<void> deleteStory(String id);
}

@Injectable(as: StoryRepository)
class StoryRepositoryImpl implements StoryRepository {
  final StoryApiClient<StoryRequest, StoryResponse> _apiClient;
  final SharedPrefStorage _prefStorage;

  new(@Named(ApiClientNames.story) this._apiClient, this._prefStorage);

  @override
  Future<List<Story>> getStories({int page = 1}) async {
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
    // .filterBy('isPublish = true');
    final response = await _apiClient.getItems(
      page: page,
      expand: query.expandParam,
      field: query.fieldParam,
      filter: query.filterParam,
    );

    final stories = response.items.map((e) => e.toStory()).toList();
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
