import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/reimburse_pay/model/expense_details_response.dart';
import 'package:claradonaldson_app/features/terms_and_condition/model/terms_and_condition_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class ExpenseDetailsApi {
  static final ExpenseDetailsApi _singleton = ExpenseDetailsApi._internal();
  ExpenseDetailsApi._internal();

  static ExpenseDetailsApi get instance => _singleton;

  Future<ExpenseDetailsResponse> expenseDetails({
    required String expenseId,
  }) async {
    try {
      Response response = await getHttp(EndPoints.expenseDetials(expenseId));
      if (response.statusCode == 200) {
        final data = ExpenseDetailsResponse.fromRawJson(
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
