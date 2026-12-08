import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../model/request/batch_request.dart';
import '../../model/response/batch_response.dart';

part 'batch_apiclient.g.dart';

@RestApi()
abstract class BatchApiClient {
  factory BatchApiClient(Dio dio, {String baseUrl}) = _BatchApiClient;

  @POST('/batch')
  Future<List<BatchResponse>> batch(
    @Body(nullToAbsent: true) BatchRequest body,
  );

  @POST('/batch')
  Future<List<BatchResponse>> batchWithFile(
    @Body(nullToAbsent: true) FormData formData,
  );
}
