import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/travel_expense_list/model/expense_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class ExpenseApi {
  static final ExpenseApi _singleton = ExpenseApi._internal();
  ExpenseApi._internal();

  static ExpenseApi get instance => _singleton;

  Future<ExpenseResponse> expenseApi({required int id}) async {
    try {
      Response response = await getHttp(EndPoints.expense(id));
      if (response.statusCode == 200) {
        final data = ExpenseResponse.fromRawJson(json.encode(response.data));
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
