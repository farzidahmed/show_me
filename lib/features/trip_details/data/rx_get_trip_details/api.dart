import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/trip_details/model/trip_details_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetTripDetailsApi {
  static final GetTripDetailsApi _singleton = GetTripDetailsApi._internal();
  GetTripDetailsApi._internal();

  static GetTripDetailsApi get instance => _singleton;

  Future<TripDetailsResponse> getTripDetails({required int id}) async {
    try {
      Response response = await getHttp(EndPoints.tripDetails(id));
      if (response.statusCode == 200) {
        final data = TripDetailsResponse.fromRawJson(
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
