import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/wallet_list/model/members_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetMembersApi {
  static final GetMembersApi _singleton = GetMembersApi._internal();
  GetMembersApi._internal();

  static GetMembersApi get instance => _singleton;

  Future<MembersResponse> getMembers() async {
    try {
      Response response = await getHttp(EndPoints.getMemnbers());
      if (response.statusCode == 200) {
        final data = MembersResponse.fromRawJson(json.encode(response.data));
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
