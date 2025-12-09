import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class EditExpenseApi {
  static final EditExpenseApi _singleton = EditExpenseApi._internal();
  EditExpenseApi._internal();

  static EditExpenseApi get instance => _singleton;

  Future<Map> editExpense({
    required String title,
    required String ammount,
    required String currency,
    required String date,
    required String paidBY,
    required String description,
    required int tripId,
    required int expenseId,

    required List<String> splite,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "title": title,
        "amount": ammount,
        "currency": currency,
        "date": date,
        "paid_by": paidBY,
        "description": description,
        "split_users": splite,
      });

      Response response = await putHttp(
        EndPoints.editExpense(tripId, expenseId),
        data,
      );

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
