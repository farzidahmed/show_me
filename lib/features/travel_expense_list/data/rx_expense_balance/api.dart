import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/travel_expense_list/model/expense_balance_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class ExpenseBalanceApi {
  static final ExpenseBalanceApi _singleton = ExpenseBalanceApi._internal();
  ExpenseBalanceApi._internal();

  static ExpenseBalanceApi get instance => _singleton;

  Future<ExpenseBalanceResponse> expenseBalance({required int id}) async {
    try {
      Response response = await getHttp(EndPoints.balanceExpense(id));
      if (response.statusCode == 200) {
        final data = ExpenseBalanceResponse.fromRawJson(
          json.encode(response.data),
        );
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
