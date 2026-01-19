import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/wallet_list/model/person_docs_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetdocumentsPersonApi {
  static final GetdocumentsPersonApi _singleton =
      GetdocumentsPersonApi._internal();
  GetdocumentsPersonApi._internal();

  static GetdocumentsPersonApi get instance => _singleton;

  Future<PersonDocsResponse> getDocuments({required int id}) async {
    try {
      Response response = await getHttp(EndPoints.getDocuments(id));
      if (response.statusCode == 200) {
        final data = PersonDocsResponse.fromRawJson(json.encode(response.data));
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
