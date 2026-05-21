import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class PaymentApi {
  static final PaymentApi _singleton = PaymentApi._internal();
  PaymentApi._internal();

  static PaymentApi get instance => _singleton;

  Future<Map> paymentExpense({required int id}) async {
    try {
      Response response = await postHttp(EndPoints.stripePayment(id));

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
