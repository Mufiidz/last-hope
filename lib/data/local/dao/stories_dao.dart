import 'package:drift/drift.dart';

import '../../../base/base_dao.dart';
import '../../../model/response/paging_response.dart';
import '../app_database.dart';

part 'stories_dao.g.dart';

@DriftAccessor(tables: [Stories])
class StoriesDao extends DatabaseAccessor<AppDatabase>
    with _$StoriesDaoMixin, BaseDao<StoryTable, AppDatabase> {
  new(super.attachedDatabase);

  @override
  Future<StoryTable?> create(StoryTable table) =>
      into(stories).insertReturningOrNull(table);

  @override
  Future<int> deleteItem(String id) {
    // TODO: implement deleteItem
    throw UnimplementedError();
  }

  @override
  Future<StoryTable?> getItem(String id) {
    // TODO: implement getItem
    throw UnimplementedError();
  }

  @override
  Future<PagingResponse<StoryTable>> getItems({
    int page = 1,
    int perPage = 10,
  }) {
    // TODO: implement getItems
    throw UnimplementedError();
  }
}
