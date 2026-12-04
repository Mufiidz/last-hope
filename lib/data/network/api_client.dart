import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../model/request/story_request.dart';
import '../../model/response/paging_response.dart';
import 'query_param_key.dart';

part 'api_client.g.dart';

@RestApi(parser: Parser.DartMappable)
abstract class ApiClient<REQUEST, RESPONSE> {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST('/records')
  Future<RESPONSE> create(
    @Body(nullToAbsent: true) StoryRequest body, {
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @GET('/records')
  Future<PagingResponse<RESPONSE>> getItems({
    @Query(QueryParamKey.page) int? page,
    @Query(QueryParamKey.perPage) int? perPage,
    @Query(QueryParamKey.sort) String? sort,
    @Query(QueryParamKey.filter) String? filter,
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @GET('/records/{id}')
  Future<RESPONSE> getItem(
    @Path('id') String id, {
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @PATCH('records/{id}')
  Future<RESPONSE> update(
    @Path('id') String id,
    @Body() REQUEST body, {
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @DELETE('records/{id}')
  Future<void> delete(
    @Path('id') String id, {
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });
}
