import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/wallet_list/model/documents_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetdocumentsApi {
  static final GetdocumentsApi _singleton = GetdocumentsApi._internal();
  GetdocumentsApi._internal();

  static GetdocumentsApi get instance => _singleton;

  Future<DocumentsResponse> getDocuments({required int id}) async {
    try {
      Response response = await getHttp(EndPoints.getDocuments(id));
      if (response.statusCode == 200) {
        final data = DocumentsResponse.fromRawJson(json.encode(response.data));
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
