import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/exception_handler/data_source.dart';

final class AddPersonApi {
  static final AddPersonApi _singleton = AddPersonApi._internal();
  AddPersonApi._internal();
  static AddPersonApi get instance => _singleton;

  Future<Map> addMember({
    required String userId,

  }) async {
    try {
      Map data = {
        "user_id": userId,

      };

      Response response = await postHttp(EndPoints.addMember(), data);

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
