// ignore_for_file: avoid_returning_this

import 'package:dio/dio.dart';

import '../model/picked_file_item.dart';
import '../model/request/attachment_request.dart';
import '../model/request/batch_request.dart';
import '../model/request/story_request.dart';
import '../utils/export_utils.dart';

class BatchBuilder {
  final List<ItemBatchRequest> _requests = [];
  final FormData _formData = FormData();

  BatchBuilder add<T>(MethodType methodType, {T? body, String? collection}) {
    final batchRequest = switch (body) {
      StoryRequest() => ItemBatchRequest(
        method: methodType,
        url: _createEndpoint('stories'),
        body: body,
      ),
      AttachmentRequest() => ItemBatchRequest(
        method: methodType,
        url: _createEndpoint('attachments'),
        body: body,
      ),
      null when methodType == .get || methodType == .delete => () {
        if (collection != null && collection.isNotEmpty) {
          return ItemBatchRequest<T>(
            method: methodType,
            url: _createEndpoint(collection),
          );
        } else {
          return null;
        }
      }(),
      _ => null,
    };

    if (batchRequest != null) {
      _requests.add(batchRequest);
    }
    return this;
  }

  Future<BatchBuilder> attachment(
    MethodType methodType,
    AttachmentRequest body,
    PickedFileItem attachment,
  ) async {
    final requestIndex = _requests.length;
    add(methodType, body: body);
    _formData.files.add(
      MapEntry(
        'requests.$requestIndex.content',
        await MultipartFile.fromFile(
          attachment.path,
          filename: attachment.name,
        ),
      ),
    );
    return this;
  }

  Future<BatchBuilder> attachments(
    MethodType methodType,
    AttachmentRequest body,
    List<PickedFileItem> attachments,
  ) async {
    final requestIndex = _requests.length;
    add(methodType, body: body);
    AppLogger.debug(attachments);
    for (final file in attachments) {
      _formData.files.add(
        MapEntry(
          'requests.$requestIndex.contents',
          await MultipartFile.fromFile(file.path, filename: file.name),
        ),
      );
    }
    return this;
  }

  void build() {
    final batch = BatchRequest(_requests);
    _formData.fields.add(MapEntry('@jsonPayload', batch.toJson()));
  }

  BatchRequest get request => BatchRequest(_requests);

  FormData get formData => _formData;

  String _createEndpoint(String collection) =>
      '/api/collections/$collection/records';
}
