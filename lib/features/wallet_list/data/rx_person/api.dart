import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/wallet_list/model/person_response_wallet.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class GetPersonApi {
  static final GetPersonApi _singleton = GetPersonApi._internal();
  GetPersonApi._internal();

  static GetPersonApi get instance => _singleton;

  Future<PersonResponseWallet> getPerson() async {
    try {
      Response response = await getHttp(EndPoints.getPerson());
      if (response.statusCode == 200) {
        final data = PersonResponseWallet.fromRawJson(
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
