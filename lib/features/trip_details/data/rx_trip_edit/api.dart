import 'dart:convert';
import 'dart:io';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class EditTripAPi {
  static final EditTripAPi _singleton = EditTripAPi._internal();
  EditTripAPi._internal();

  static EditTripAPi get instance => _singleton;

  Future<Map> editTrip({
    required String tirpName,
    required String destination,
    required String startDate,
    required String endDate,
    required String description,
    required int id,

    File? image,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "trip_name": tirpName,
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
      Response response = await putHttp(EndPoints.editTrip(id), data);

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
