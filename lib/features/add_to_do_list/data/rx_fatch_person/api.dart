import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/add_to_do_list/model/person_reponse.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetFatchPersonApi {
  static final GetFatchPersonApi _singleton = GetFatchPersonApi._internal();
  GetFatchPersonApi._internal();

  static GetFatchPersonApi get instance => _singleton;

  Future<PersonResponse> getFatchPerson({required int id}) async {
    try {
      Response response = await getHttp(EndPoints.member(id));
      if (response.statusCode == 200) {
        final data = PersonResponse.fromRawJson(json.encode(response.data));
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
