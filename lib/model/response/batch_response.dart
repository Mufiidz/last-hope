import 'package:dart_mappable/dart_mappable.dart';

part 'batch_response.mapper.dart';

@MappableClass()
class BatchResponse with BatchResponseMappable {
  final int status;
  final Map<String, dynamic>? body;

  const BatchResponse({required this.status, this.body});

  factory BatchResponse.fromJson(dynamic json) {
    if (json is Map<String, dynamic>) return BatchResponseMapper.fromMap(json);
    if (json is String) return BatchResponseMapper.fromJson(json);
    return throw Exception(
      "The argument type '${json.runtimeType}' can't be assigned",
    );
  }
}
