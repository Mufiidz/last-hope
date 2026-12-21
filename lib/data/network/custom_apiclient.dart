import 'package:dart_mappable/dart_mappable.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../model/response/paging_response.dart';
import 'query_param_key.dart';

part 'custom_apiclient.g.dart';

@RestApi(parser: Parser.DartMappable)
abstract class CustomApiClient {
  factory CustomApiClient(Dio dio, {String baseUrl}) = _CustomApiClient;

  @GET('/{collection}/records')
  Future<PagingResponse<T>> getItems<T>(
    @Path('collection') String collection, {
    @Query(QueryParamKey.page) int? page,
    @Query(QueryParamKey.perPage) int? perPage,
    @Query(QueryParamKey.sort) String? sort,
    @Query(QueryParamKey.filter) String? filter,
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });

  @GET('/{collection}/records/{id}')
  Future<dynamic> getItemDynamic(
    @Path('collection') String collection,
    @Path('id') String id, {
    @Query(QueryParamKey.expand) String? expand,
    @Query(QueryParamKey.field) String? field,
  });
}

enum CollectionType { feeds }

extension CustomApiclientX on CustomApiClient {
  Future<T> getItem<T>(
    String collection, {
    required String id,
    String? expand,
    String? field,
  }) async {
    final response = await getItemDynamic(
      collection,
      id,
      expand: expand,
      field: field,
    );

    if (response is T) return response;

    if (response is String) {
      final trimmed = response.trim();
      if (trimmed.startsWith('{') || trimmed.startsWith('[')) {
        return MapperContainer.globals.fromJson<T>(trimmed);
      }
    }

    return MapperContainer.globals.fromValue<T>(response);
  }
}
