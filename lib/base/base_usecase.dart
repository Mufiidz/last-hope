import 'dart:async';

import 'package:dart_mappable/dart_mappable.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../network/network_exception.dart';
import '../utils/export_utils.dart';
import 'base_exception.dart';
import 'result.dart';

abstract class BaseUseCase<T, Param> {
  @protected
  Future<T> execute(Param param);

  Future<Result<T>> call(Param param) => safeExecute(param);

  Future<Result<T>> safeExecute(Param param) async {
    try {
      final result = await execute(param);
      return Result.success(result);
    } on DioException catch (e) {
      AppLogger.error(
        'DioException($e)',
        tag: 'Baseusecase',
        error: e,
        stackTrace: e.stackTrace,
      );
      final error = e.error;
      return switch (error) {
        SessionExpiredException() => Completer<Result<T>>().future,
        BaseException() => Result.error(error),
        _ => Result.error(
          NetworkException(e.message.orDefault('Terjadi Kesalahan')),
        ),
      };
    } on BaseException catch (e) {
      if (e is SessionExpiredException) {
        // TODO: Handle SessionExpiredException
        return Result.error(e);
      }
      return Result.error(e);
    } on MapperException catch (e) {
      AppLogger.error('ErrorBaseUsecase: $e', tag: 'MapperException', error: e);
      if (kDebugMode) {
        return Result.error(ErrorException(e.message));
      }
      return Result.error(ErrorException('Terjadi Kesalahan'));
    } catch (e) {
      AppLogger.error('ErrorBaseUsecase: $e', tag: 'Baseusecase', error: e);
      return Result.error(ErrorException('Terjadi Kesalahan'));
    }
  }
}

class NoParam {
  const NoParam();
}
