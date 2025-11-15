import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class ChangePassApi {
  static final ChangePassApi _singleton = ChangePassApi._internal();
  ChangePassApi._internal();

  static ChangePassApi get instance => _singleton;

  Future<Map> changePass({
    required String oldPass,
    required String newPass,
    required String confirmPass,
  }) async {
    try {
      Map data = {
        "old_password": oldPass,
        'new_password': newPass,
        'confirm_password': confirmPass,
      };
      Response response = await postHttp(EndPoints.changePassword(), data);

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
