import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class DeleteTodoApi {
  static final DeleteTodoApi _singleton = DeleteTodoApi._internal();
  DeleteTodoApi._internal();
  static DeleteTodoApi get instance => _singleton;

  Future<Map> deleteTodo({required int id}) async {
    try {
      Response response = await deleteHttp(EndPoints.deleteTodo(id));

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
