import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/wallet_list/model/search_documents_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetSearchDocumentsApi {
  static final GetSearchDocumentsApi _singleton =
      GetSearchDocumentsApi._internal();
  GetSearchDocumentsApi._internal();

  static GetSearchDocumentsApi get instance => _singleton;

  Future<SearchDocumentsResponse> getSearchDocuments({required String searchQuery}) async {
    try {
      Response response = await getHttp(EndPoints.searchDocments(searchQuery));
      if (response.statusCode == 200) {
        final data = SearchDocumentsResponse.fromRawJson(
          json.encode(response.data),
        );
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
