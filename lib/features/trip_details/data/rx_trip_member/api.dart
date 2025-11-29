import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/trip_details/model/member_list_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetMemberListApi {
  static final GetMemberListApi _singleton = GetMemberListApi._internal();
  GetMemberListApi._internal();

  static GetMemberListApi get instance => _singleton;

  Future<MemberListResponse> getMember({required int id}) async {
    try {
      Response response = await getHttp(EndPoints.memberList(id));
      if (response.statusCode == 200) {
        final data = MemberListResponse.fromRawJson(json.encode(response.data));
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
