import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class SendMessageApi {
  static final SendMessageApi _singleton = SendMessageApi._internal();
  SendMessageApi._internal();

  static SendMessageApi get instance => _singleton;

  Future<Map> sendMessage({
    required String chatId,
    required String message,
  }) async {
    try {
      FormData data = FormData.fromMap({"chat_id": chatId, "message": message});

      Response response = await postHttp(EndPoints.sendMessage(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (e) {
      rethrow;
    }
  }
}
