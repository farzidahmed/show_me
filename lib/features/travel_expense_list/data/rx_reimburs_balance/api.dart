import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/travel_expense_list/model/reimburse_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class ReimburseBalanceApi {
  static final ReimburseBalanceApi _singleton = ReimburseBalanceApi._internal();
  ReimburseBalanceApi._internal();

  static ReimburseBalanceApi get instance => _singleton;

  Future<ReimburseBalanceResponse> reimburseBalance({required int id}) async {
    try {
      Response response = await getHttp(EndPoints.reimburseBalance(id));
      if (response.statusCode == 200) {
        final data = ReimburseBalanceResponse.fromRawJson(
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
