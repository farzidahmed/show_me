import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/wallet_list/model/member_search_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetSearchMemeberApi {
  static final GetSearchMemeberApi _singleton = GetSearchMemeberApi._internal();
  GetSearchMemeberApi._internal();

  static GetSearchMemeberApi get instance => _singleton;

  Future<MemberSearchResponse> getMemberSearch({
    required String searchQuery,
  }) async {
    try {
      Response response = await getHttp(EndPoints.searchMember(searchQuery));
      if (response.statusCode == 200) {
        final data = MemberSearchResponse.fromRawJson(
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
