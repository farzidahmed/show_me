import 'dart:convert';

import 'package:dio/dio.dart';

import '/networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class DeleteMembersApi {
  static final DeleteMembersApi _singleton = DeleteMembersApi._internal();
  DeleteMembersApi._internal();
  static DeleteMembersApi get instance => _singleton;

  Future<Map> deleteMembers({required String id}) async {
    try {
      Response response = await deleteHttp(EndPoints.deleteMembers(id));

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
