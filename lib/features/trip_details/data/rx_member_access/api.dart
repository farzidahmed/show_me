import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class AccessMemberAPi {
  static final AccessMemberAPi _singleton = AccessMemberAPi._internal();
  AccessMemberAPi._internal();

  static AccessMemberAPi get instance => _singleton;

  Future<Map> accessMember({
    required String permission,
    required String userId,

    required int id,
  }) async {
    try {
      FormData data = FormData.fromMap({"permission": permission});

      Response response = await patchHttp(
        EndPoints.accessMember(id, userId),
        data,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (e) {
      rethrow;
    }
  }
}
