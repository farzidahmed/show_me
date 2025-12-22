import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/group_chat/model/chat_retrive_api.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetChatRetriveApi {
  static final GetChatRetriveApi _singleton = GetChatRetriveApi._internal();
  GetChatRetriveApi._internal();

  static GetChatRetriveApi get instance => _singleton;

  Future<ChatRetriveResponse> getChatRetrive({required int id}) async {
    try {
      Response response = await getHttp(EndPoints.chatRetrive(id));
      if (response.statusCode == 200) {
        final data = ChatRetriveResponse.fromRawJson(
          json.encode(response.data),
        );
        return data;
      } else {
        log('Error: ${response.statusCode}');
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (e) {
      rethrow;
    }
  }
}
