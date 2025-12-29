import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class DeleteTripApi {
  static final DeleteTripApi _singleton = DeleteTripApi._internal();
  DeleteTripApi._internal();
  static DeleteTripApi get instance => _singleton;

  Future<Map> deleteTrip({required int id}) async {
    try {
      Response response = await deleteHttp(EndPoints.deleteTrip(id));

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
