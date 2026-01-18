import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/calender/model/calender_response.dart';
import 'package:claradonaldson_app/features/home/model/get_trip_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class CalenderListApi {
  static final CalenderListApi _singleton = CalenderListApi._internal();
  CalenderListApi._internal();

  static CalenderListApi get instance => _singleton;

  Future<CalenderResponse> calender({required String date}) async {
    try {
      Response response = await getHttp(EndPoints.calender(date));
      if (response.statusCode == 200) {
        final data = CalenderResponse.fromRawJson(json.encode(response.data));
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
