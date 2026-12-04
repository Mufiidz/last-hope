import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../model/response/paging_response.dart';
import 'query_param_key.dart';

part 'api_client.g.dart';

@RestApi(parser: Parser.DartMappable)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST('/records')
  Future<Map<String, dynamic>> create(
    @Body(nullToAbsent: true) Map<String, dynamic> body, {
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @GET('/records')
  Future<PagingResponse<Map<String, dynamic>>> getItems({
    @Query(QueryParamKey.page) int? page,
    @Query(QueryParamKey.perPage) int? perPage,
    @Query(QueryParamKey.sort) String? sort,
    @Query(QueryParamKey.filter) String? filter,
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @GET('/records/{id}')
  Future<Map<String, dynamic>> getItem(
    @Path('id') String id, {
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @PATCH('records/{id}')
  Future<Map<String, dynamic>> update(
    @Path('id') String id,
    @Body() Map<String, dynamic> body, {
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
