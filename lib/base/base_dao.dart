import 'package:drift/drift.dart';

import '../model/response/paging_response.dart';

mixin BaseDao<T extends DataClass, DB extends GeneratedDatabase>
    on DatabaseAccessor<DB> {
  Future<T?> create(T table);
  Future<T?> getItem(String id);
  Future<PagingResponse<T>> getItems({int page = 1, int perPage = 10});
  Future<int> deleteItem(String id);
  Expression<bool> checkId(ColumnFilters<String> column, String id) =>
      column.equals(id);
}
