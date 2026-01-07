import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/exception_handler/data_source.dart';

final class TokenApi {
  static final TokenApi _singleton = TokenApi._internal();
  TokenApi._internal();
  static TokenApi get instance => _singleton;

  Future<Map> token({
    required String deviceId,
    required String fcm,

  }) async {
    try {
      Map data = {
        "device_id": deviceId,
        'token': fcm,
   
      };

      Response response = await postHttp(EndPoints.token(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}