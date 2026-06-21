import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class EditBookingApi {
  static final EditBookingApi _singleton = EditBookingApi._internal();
  EditBookingApi._internal();

  static EditBookingApi get instance => _singleton;

  Future<Map> editBookingTrip({
    required String bookingName,
    required String startDate,
    required String destination,
    required String startTime,
    required String endTime,
    String? endDate,
    required String confirmationNumber,
    required String travelNotes,
    required int id,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "booking_name": bookingName,
        "date": startDate,
        "destination": destination,
        "start_time": startTime,
        "end_time": endTime,
        if (endDate != null)
          "end_date": (endDate == null || endDate.isEmpty) ? null : endDate,
        "confirmation_number": confirmationNumber,
        "travel_notes": travelNotes,
      });

      Response response = await putHttp(EndPoints.editBooking(id), data);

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
