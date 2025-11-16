import 'dart:convert';
import 'dart:io';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class AddTripApi {
  static final AddTripApi _singleton = AddTripApi._internal();
  AddTripApi._internal();

  static AddTripApi get instance => _singleton;

  Future<Map> addTrip({
    required String tripName,
    required String destination,
    required String startDate,
    required String endDate,
    required String description,

    File? image,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "trip_name": tripName,
        "destination": destination,
        "start_date": startDate,
        "end_date": endDate,
        "description": description,
      });
      if (image != null && await File(image.path).exists()) {
        data.files.add(
          MapEntry('image', await MultipartFile.fromFile(image.path)),
        );
      }
      Response response = await postHttp(EndPoints.addTrip(), data);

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
