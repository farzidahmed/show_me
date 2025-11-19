import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/travel_expense/model/get_expense_list_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetExpenceListApi {
  static final GetExpenceListApi _singleton = GetExpenceListApi._internal();
  GetExpenceListApi._internal();

  static GetExpenceListApi get instance => _singleton;

  Future<GetExpenseListResponse> getExpenseList() async {
    try {
      Response response = await getHttp(EndPoints.expenselist());
      if (response.statusCode == 200) {
        final data = GetExpenseListResponse.fromRawJson(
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
