import 'dart:convert';
import 'dart:io';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class BookingAddDocumentsApi {
  static final BookingAddDocumentsApi _singleton =
      BookingAddDocumentsApi._internal();
  BookingAddDocumentsApi._internal();

  static BookingAddDocumentsApi get instance => _singleton;

  Future<Map> bookingAddDocuments({
    required String title,
    required String number,
    required String issueDate,
    required String expiryDate,
    required String notes,
    required String location,
    required int id,
    File? file,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "title": title,
        "number": number,
        "issue_date": issueDate,
        "expiry_date": expiryDate,
        "location": location,
        "notes": notes,
      });
      if (file != null && await File(file.path).exists()) {
        data.files.add(
          MapEntry('file', await MultipartFile.fromFile(file.path)),
        );
      }
      Response response = await postHttp(EndPoints.bookingAttachtament(id), data);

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
