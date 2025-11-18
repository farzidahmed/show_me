import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class UpdateBookingApi {
  static final UpdateBookingApi _singleton = UpdateBookingApi._internal();
  UpdateBookingApi._internal();

  static UpdateBookingApi get instance => _singleton;

  Future<Map> updateBooking({
    required String bookingName,
    required String date,
    required String startTime,
    required String endTime,
    required String location,
    required String confirmationNumber,
    required String travel,
    required String destination,
    required int id,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "booking_name": bookingName,
        "date": date,
        "destination": destination,
        "start_time": startTime,
        "end_time": endTime,
        "confirmation_number": confirmationNumber,
        "travel_notes": travel,
      });

      Response response = await putHttp(EndPoints.update(id), data);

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
