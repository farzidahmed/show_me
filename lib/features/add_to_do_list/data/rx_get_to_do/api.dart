import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/add_to_do_list/model/to_dos_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetTodosListApi {
  static final GetTodosListApi _singleton = GetTodosListApi._internal();
  GetTodosListApi._internal();

  static GetTodosListApi get instance => _singleton;

  Future<TodosResponse> getTOdos({
    required String status,
    required int id,
  }) async {
    try {
      Response response = await getHttp(EndPoints.todosList(id, status));
      if (response.statusCode == 200) {
        final data = TodosResponse.fromRawJson(json.encode(response.data));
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
