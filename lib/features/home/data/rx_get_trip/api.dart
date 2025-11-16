import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/home/model/get_trip_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetTripApi {
  static final GetTripApi _singleton = GetTripApi._internal();
  GetTripApi._internal();

  static GetTripApi get instance => _singleton;

  Future<GetTripResponse> getTrip({required String status}) async {
    try {
      Response response = await getHttp(EndPoints.getTrip(status));
      if (response.statusCode == 200) {
        final data = GetTripResponse.fromRawJson(json.encode(response.data));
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
