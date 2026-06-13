import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/exception_handler/data_source.dart';

final class AddBookingApi {
  static final AddBookingApi _singleton = AddBookingApi._internal();
  AddBookingApi._internal();
  static AddBookingApi get instance => _singleton;

  Future<Map> addBooking({
    required String bookingName,
    required String date,
    required String destination,
    required String startTime,
    String? endTime,
    String? endDate,
    String? confirmationNumber,
    String? travelNotes,
    required int id,
  }) async {
    try {
      Map data = {
        "booking_name": bookingName,
        "start_date": date,
        "destination": destination,
        "start_time": startTime,
        "end_time": (endTime == null || endTime.isEmpty) ? null : endTime,
        "end_date": (endDate == null || endDate.isEmpty) ? null : endDate,
        "confirmation_number": confirmationNumber,
        "travel_notes": travelNotes,
      };

      Response response = await postHttp(EndPoints.addBooking(id), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
