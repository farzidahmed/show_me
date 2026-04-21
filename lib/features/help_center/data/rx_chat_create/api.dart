import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class ChatCreateApi {
  static final ChatCreateApi _singleton = ChatCreateApi._internal();
  ChatCreateApi._internal();

  static ChatCreateApi get instance => _singleton;

  Future<Map> chatCreate() async {
    try {
      final Map<String, dynamic> data = {}; // ✅ FormData er bodole ei line

      Response response = await postHttp(EndPoints.chatCreate(), data);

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
