import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../model/response/attachment_response.dart';
import '../../model/response/paging_response.dart';
import 'query_param_key.dart';

part 'attachment_apiclient.g.dart';

@RestApi(parser: Parser.DartMappable)
abstract class AttachmentApiClient {
  factory AttachmentApiClient(Dio dio, {String baseUrl}) = _AttachmentApiClient;

  @POST('/records')
  @MultiPart()
  Future<AttachmentResponse> create(
    @Part() Map<String, dynamic> body, {
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @GET('/records')
  Future<PagingResponse> getItems({
    @Query(QueryParamKey.page) int? page,
    @Query(QueryParamKey.perPage) int? perPage,
    @Query(QueryParamKey.sort) String? sort,
    @Query(QueryParamKey.filter) String? filter,
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @GET('/records/{id}')
  Future<AttachmentResponse> getItem(
    @Path('id') String id, {
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @PATCH('records/{id}')
  Future<AttachmentResponse> update(
    @Path('id') String id,
    @Body() dynamic body, {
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
