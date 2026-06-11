import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/exception_handler/data_source.dart';

final class EditPersonApi {
  static final EditPersonApi _singleton = EditPersonApi._internal();
  EditPersonApi._internal();
  static EditPersonApi get instance => _singleton;

  Future<Map> editMember({
    required int id,
    required String name,
  }) async {
    try {
      Map data = {
        "name": name,
      };

      Response response = await putHttp(EndPoints.editMember(id), data);

      if (response.statusCode == 200 || response.statusCode == 201 || response.statusCode == 202) {
        final responseData = json.decode(json.encode(response.data));
        return responseData;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
