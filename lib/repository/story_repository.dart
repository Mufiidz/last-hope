import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../base/base_exception.dart';
import '../data/network/batch_apiclient.dart';
import '../data/network/story_apiclient.dart';
import '../mapper/story_mapper.dart';
import '../model/request/attachment_request.dart';
import '../model/request/batch_request.dart';
import '../model/request/story_request.dart';
import '../model/story.dart';
import '../network/api_query_builder.dart';
import '../utils/export_utils.dart';

abstract class StoryRepository {
  Future<List<Story>> getStories({int page});
  Future<String> postStory(BatchRequest req);
  Future<Story> updateStory(StoryRequest body);
  Future<void> deleteStory(String id);
}

@Injectable(as: StoryRepository)
class StoryRepositoryImpl implements StoryRepository {
  final StoryApiClient _apiClient;
  final BatchApiClient _batchApiClient;

  new(this._apiClient, this._batchApiClient);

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
  Future<String> postStory(BatchRequest req) async {
    try {
      final formData = FormData();

      final body = req.toJson();

      AppLogger.debug(body, tag: 'postStory');

      formData.fields.add(MapEntry('@jsonPayload', body));

      for (var i = 0; i < req.requests.length; i++) {
        final request = req.requests[i];
        final body = request.body;
        if (body is AttachmentRequest) {
          for (var element in body.pickedFiles) {
            formData.files.add(
              MapEntry(
                'requests.$i.content',
                await MultipartFile.fromFile(element.path),
              ),
            );
          }
          // final pathFile = body.pickedFiles.first.path;
          // formData.files.add(
          //   MapEntry(
          //     'requests.$i.content',
          //     await MultipartFile.fromFile(pathFile),
          //   ),
          // );
        }
      }

      AppLogger.debug(formData, tag: 'postStory');

      await _batchApiClient.batchWithFile(formData);

      return 'Success upload story';
    } catch (e) {
      AppLogger.error(e, error: e);
      rethrow;
    }
  }

  @override
  Future<void> deleteStory(String id) => _apiClient.delete(id);

  // @override
  // Future<Story> postStory(StoryRequest body) async {
  //   final user = _prefStorage.getObject<User>(SharedPrefKey.user);
  //   final currentUId = user?.id;

  //   AppLogger.debug(currentUId, tag: 'User Id');

  //   if (currentUId.isNullOrEmpty()) {
  //     throw ErrorException('User Id cant be empty');
  //   }

  //   body = body.copyWith(creatorId: currentUId, id: null);
  //   AppLogger.debug(body, tag: 'body');
  //   final response = await _apiClient.create(body);
  //   final story = response.toStory();
  //   return story;
  // }

  @override
  Future<Story> updateStory(StoryRequest body) async {
    final id = body.getId();
    if (id.isEmpty) throw ErrorException('Id cant be empty');
    final response = await _apiClient.update(id, body);
    final story = response.toStory();
    return story;
  }
}
