import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class DeleteDocumentsApi {
  static final DeleteDocumentsApi _singleton = DeleteDocumentsApi._internal();
  DeleteDocumentsApi._internal();
  static DeleteDocumentsApi get instance => _singleton;

  Future<Map> deleteDocuments({required int id}) async {
    try {
      Response response = await deleteHttp(EndPoints.deleteDocuments(id));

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
