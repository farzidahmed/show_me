import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/privecy_policy/model/privacy_policy_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';


final class TermsAndConditionApi {
  static final TermsAndConditionApi _singleton =
      TermsAndConditionApi._internal();
  TermsAndConditionApi._internal();

  static TermsAndConditionApi get instance => _singleton;

  Future<PrivecyPolicyResponse> termsAndCondition() async {
    try {
      Response response = await getHttp(EndPoints.termsAndCondition());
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