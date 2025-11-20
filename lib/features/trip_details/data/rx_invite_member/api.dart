import 'dart:convert';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class InviteMemberAPi {
  static final InviteMemberAPi _singleton = InviteMemberAPi._internal();
  InviteMemberAPi._internal();

  static InviteMemberAPi get instance => _singleton;

  Future<Map> inviteMember({required String email, required int id}) async {
    try {
      FormData data = FormData.fromMap({"email": email});

      Response response = await postHttp(EndPoints.inviteMember(id), data);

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
