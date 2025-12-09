import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class AddExpenseApi {
  static final AddExpenseApi _singleton = AddExpenseApi._internal();
  AddExpenseApi._internal();

  static AddExpenseApi get instance => _singleton;

  Future<Map> addExpense({
    required String title,
    required String ammount,
    required String currency,
    required String date,
    required String paidBY,
    required String description,
    required int id,
    required List<String> splite,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "title": title,
        "amount": ammount,
        "currency": currency,
        "date":date,
        "paid_by":paidBY,
        "description":description,
        "split_users":splite,
     
      });

      Response response = await postHttp(EndPoints.addExpense(id), data);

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
