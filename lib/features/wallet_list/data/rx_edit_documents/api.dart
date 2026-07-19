// import 'dart:convert';
// import 'dart:io';

// import 'package:dio/dio.dart';

// import '/networks/endpoints.dart';
// import '../../../../../../networks/dio/dio.dart';
// import '../../../../../../networks/exception_handler/data_source.dart';

// final class EditDocumentsApi {
//   static final EditDocumentsApi _singleton = EditDocumentsApi._internal();
//   EditDocumentsApi._internal();
//   static EditDocumentsApi get instance => _singleton;

//   Future<Map> editDocuments({
//     required String title,
//     required String number,
//     required String issueDate,
//     required String expiryDate,
//     required String location,
//     required String notes,
//     required int id,
//     File? file,
//   }) async {
//     try {
//       Map data = {
//         "title": title,
//         'number': number,
//         "issue_date": issueDate,
//         "expiry_date": expiryDate,
//         "location": notes,
//         // "file": notes,
//         "notes": notes,
//       };
//       if (file != null && await File(file.path).exists()) {
//         data.files.add(
//           MapEntry('file', await MultipartFile.fromFile(file.path)),
//         );
//       }
//       Response response = await putHttp(EndPoints.editDocuments(id), data);

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = json.decode(json.encode(response.data));
//         return data;
//       } else {
//         throw DataSource.DEFAULT.getFailure();
//       }
//     } catch (error) {
//       rethrow;
//     }
//   }
// }

import 'dart:convert';
import 'dart:io';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class EditDocumentsApi {
  static final EditDocumentsApi _singleton = EditDocumentsApi._internal();
  EditDocumentsApi._internal();

  static EditDocumentsApi get instance => _singleton;

  Future<Map> editDocuments({
    required String title,
    required String number,
    required String issueDate,
    required String expiryDate,
    required String location,
    required String notes,
    required int id,
    File? file,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "title": title,
        'number': number,
        "issue_date": issueDate,
        "expiry_date": expiryDate,
        "location": location,
        // "file": notes,6
        "notes": notes,
      });
      if (file != null && await File(file.path).exists()) {
        data.files.add(
          MapEntry('avatar', await MultipartFile.fromFile(file.path)),
        );
      }
      Response response = await putHttp(EndPoints.editDocuments(id), data);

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
