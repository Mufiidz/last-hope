import 'package:dart_mappable/dart_mappable.dart';

part 'batch_request.mapper.dart';

@MappableClass()
class BatchRequest with BatchRequestMappable {
  final List<ItemBatchRequest> requests;

  const BatchRequest(this.requests);
}

@MappableClass(includeTypeId: false, ignoreNull: true)
class ItemBatchRequest<T> with ItemBatchRequestMappable<T> {
  final MethodType method;
  final String url;
  final T? body;

  new({required this.method, required this.url, this.body});
}

@MappableEnum(caseStyle: CaseStyle.upperCase)
enum MethodType { post, get, update, put, delete }
