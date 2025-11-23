import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/add_to_do_list/model/toggle_to_do_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class ToggleTodoApi {
  static final ToggleTodoApi _singleton = ToggleTodoApi._internal();
  ToggleTodoApi._internal();

  static ToggleTodoApi get instance => _singleton;

  Future<ToggleTodoResponse> toggleTodo({required int id}) async {
    try {
      Response response = await putHttp(EndPoints.toggleTOdo(id));
      if (response.statusCode == 200) {
        final data = ToggleTodoResponse.fromRawJson(json.encode(response.data));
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
