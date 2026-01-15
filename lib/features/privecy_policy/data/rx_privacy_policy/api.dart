import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/privecy_policy/model/privacy_policy_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';


final class PrivecyPolicyApi {
  static final PrivecyPolicyApi _singleton =
      PrivecyPolicyApi._internal();
  PrivecyPolicyApi._internal();

  static PrivecyPolicyApi get instance => _singleton;

  Future<PrivecyPolicyResponse> privecyPolicy() async {
    try {
      Response response = await getHttp(EndPoints.privacyPolicy());
      if (response.statusCode == 200) {
        final data = PrivecyPolicyResponse.fromRawJson(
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