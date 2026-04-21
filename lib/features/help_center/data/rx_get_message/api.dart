import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/help_center/model/get_message_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetMessageApi {
  static final GetMessageApi _singleton = GetMessageApi._internal();
  GetMessageApi._internal();

  static GetMessageApi get instance => _singleton;

  Future<GetMessageResponse> getMessage() async {
    try {
      Response response = await getHttp(EndPoints.getMessage());
      if (response.statusCode == 200) {
        final data = GetMessageResponse.fromRawJson(json.encode(response.data));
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
