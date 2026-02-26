import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/travel_expense/model/currency_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetCurrencyApi {
  static final GetCurrencyApi _singleton = GetCurrencyApi._internal();
  GetCurrencyApi._internal();

  static GetCurrencyApi get instance => _singleton;

  Future<CurrencyResponse> getCurrency() async {
    try {
      Response response = await getHttp(EndPoints.getCurrency());
      if (response.statusCode == 200) {
        final data = CurrencyResponse.fromRawJson(json.encode(response.data));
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
