import 'package:drift/drift.dart';

import '../../../base/base_dao.dart';
import '../../../model/response/paging_response.dart';
import '../app_database.dart';

part 'users_dao.g.dart';

@DriftAccessor(tables: [Users])
class UsersDao extends DatabaseAccessor<AppDatabase>
    with _$UsersDaoMixin, BaseDao<UserTable, AppDatabase> {
  new(super.attachedDatabase);

  @override
  Future<UserTable?> create(UserTable user) =>
      into(users).insertReturningOrNull(user);

  @override
  Future<UserTable?> getItem(String id) =>
      managers.users.filter((f) => checkId(f.id, id)).getSingleOrNull();

  @override
  Future<PagingResponse<UserTable>> getItems({
    int page = 1,
    int perPage = 10,
  }) async {
    final safePage = page < 1 ? 1 : page;
    final safePerPage = perPage < 10 ? 10 : perPage;
    final offset = (safePage - 1) * safePerPage;

    final totalItems = await managers.users.count();
    final totalPages = totalItems == 0 ? 0 : (totalItems / safePerPage).ceil();

    final items = await managers.users.limit(safePerPage, offset: offset).get();

    return PagingResponse<UserTable>(
      page: safePage,
      perPage: safePerPage,
      totalItems: totalItems,
      totalPages: totalPages,
      items: items,
    );
  }

  @override
  Future<int> deleteItem(String id) =>
      managers.users.filter((f) => checkId(f.id, id)).delete();
}
