import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class AddTodoApi {
  static final AddTodoApi _singleton = AddTodoApi._internal();
  AddTodoApi._internal();

  static AddTodoApi get instance => _singleton;

  Future<Map> addTodo({
    required String title,
    required String dueDate,
    required String notes,
    required String asseignedId,
    required int id
  }) async {
    try {
      FormData data = FormData.fromMap({
        "title": title,
        "due_date": dueDate,
        "notes": notes,
        "assigned_to":asseignedId
      });

      Response response = await postHttp(EndPoints.addTodo(id), data);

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
