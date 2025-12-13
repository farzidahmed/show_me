import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/home/model/search_trip_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetSearchTripApi {
  static final GetSearchTripApi _singleton = GetSearchTripApi._internal();
  GetSearchTripApi._internal();

  static GetSearchTripApi get instance => _singleton;

  Future<SearchTripResponse> getSearchTrip({
    required String searchQuery,
  }) async {
    try {
      Response response = await getHttp(EndPoints.getSearchTrip(searchQuery));
      if (response.statusCode == 200) {
        final data = SearchTripResponse.fromRawJson(json.encode(response.data));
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
