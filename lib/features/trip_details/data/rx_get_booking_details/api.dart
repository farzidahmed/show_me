import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/trip_details/model/booking_details.response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetBookingDetailsApi {
  static final GetBookingDetailsApi _singleton =
      GetBookingDetailsApi._internal();
  GetBookingDetailsApi._internal();

  static GetBookingDetailsApi get instance => _singleton;

  Future<GetBookingDetailsResponse> getBooking({required int id}) async {
    try {
      Response response = await getHttp(EndPoints.getBookingDetails(id));
      if (response.statusCode == 200) {
        final data = GetBookingDetailsResponse.fromRawJson(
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
