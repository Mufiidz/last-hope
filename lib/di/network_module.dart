import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../data/network/apiclient_name.dart';
import '../data/network/auth_apiclient.dart';
import '../data/network/custom_apiclient.dart';
import '../data/network/endpoint.dart';
import '../model/request/story_request.dart';
import '../model/response/story_response.dart';
import '../network/network_interceptor.dart';
import '../network/session_interceptor.dart';

@module
abstract class NetworkModule {
  @singleton
  List<Interceptor> provideInterceptors(
    SessionInterceptor sessionInterceptor,
    NetworkInterceptor networkInterceptor,
  ) => [sessionInterceptor, networkInterceptor];

  @lazySingleton
  Dio provideDio(List<Interceptor> interceptors) {
    final BaseOptions options = BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      responseType: ResponseType.json,
      contentType: ContentType.json.value,
      headers: {HttpHeaders.acceptHeader: ContentType.json.value},
    );

    final Dio dio = Dio(options);

    dio.interceptors.addAll(interceptors);

    if (kReleaseMode) return dio;

    final PrettyDioLogger dioLogger = PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
    );

    dio.interceptors.add(dioLogger);

    return dio;
  }

  @singleton
  AuthApiClient provideAuthApiClient(Dio dio) =>
      AuthApiClient(dio, baseUrl: Endpoint.authUrl);

  @singleton
  @Named(ApiClientNames.story)
  StoryApiClient<StoryRequest, StoryResponse> provideStoryApiClient(Dio dio) =>
      StoryApiClient(dio, baseUrl: Endpoint.storyUrl);

  @singleton
  @Named(ApiClientNames.attachment)
  AttachmentApiClient<StoryRequest, StoryResponse> provideAttachmentApiClient(
    Dio dio,
  ) => AttachmentApiClient(dio, baseUrl: Endpoint.attachmentUrl);

  @singleton
  CustomApiClient provideCustomApliClient(Dio dio) =>
      CustomApiClient(dio, baseUrl: Endpoint.collectionUrl);
}
