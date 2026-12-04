abstract class BaseRepository<REQ, RES> {
  BaseRepository(this._api, this.collection);

  final RawApiClient _api;
  final String collection;

  // Default pakai dart_mappable, bisa di-override per entity
  Map<String, dynamic> encode(REQ body) =>
      MapperContainer.globals.toMap<REQ>(body);

  RES decode(Map<String, dynamic> map) =>
      MapperContainer.globals.fromMap<RES>(map);

  Future<RES> create(REQ body, {String? expand, String? field}) async =>
      decode(await _api.create(collection, encode(body),
          expand: expand, field: field));

  Future<RES> getItem(String id, {String? expand, String? field}) async =>
      decode(await _api.getItem(collection, id, expand: expand, field: field));

  Future<RES> update(String id, REQ body,
          {String? expand, String? field}) async =>
      decode(await _api.update(collection, id, encode(body),
          expand: expand, field: field));

  Future<void> delete(String id) => _api.delete(collection, id);

  Future<PagingResponse<RES>> getItems({
    int? page,
    int? perPage,
    String? sort,
    String? filter,
    String? expand,
    String? field,
  }) async {
    final raw = await _api.getItems(collection,
        page: page,
        perPage: perPage,
        sort: sort,
        filter: filter,
        expand: expand,
        field: field);

    return PagingResponse<RES>(
      page: raw['page'],
      perPage: raw['perPage'],
      totalItems: raw['totalItems'],
      totalPages: raw['totalPages'],
      items: (raw['items'] as List)
          .cast<Map<String, dynamic>>()
          .map(decode)
          .toList(),
    );
  }
}