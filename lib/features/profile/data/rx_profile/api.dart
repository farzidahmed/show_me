import 'dart:convert';
import 'dart:developer';


import 'package:claradonaldson_app/features/profile/model/profile_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';



final class GetProfileApi {
  static final GetProfileApi _singleton = GetProfileApi._internal();
  GetProfileApi._internal();

  static GetProfileApi get instance => _singleton;

  Future<ProfileResponse> getProfile() async {
    try {
      Response response = await getHttp(EndPoints.userProfile());
      if (response.statusCode == 200) {
        final data = ProfileResponse.fromRawJson(json.encode(response.data));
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