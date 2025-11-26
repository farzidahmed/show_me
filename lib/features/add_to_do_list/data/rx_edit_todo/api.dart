import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/exception_handler/data_source.dart';

final class EditTodosApi {
  static final EditTodosApi _singleton = EditTodosApi._internal();
  EditTodosApi._internal();
  static EditTodosApi get instance => _singleton;

  Future<Map> editTodos({
    required String title,
    required String dueDdate,
    required String assignedTo,
    required String notes,
    required int id,
  }) async {
    try {
      Map data = {
        "title": title,
        'due_date': dueDdate,
        "assigned_to": assignedTo,
        "notes": notes,
      };

      Response response = await putHttp(EndPoints.editTodo(id), data);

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
