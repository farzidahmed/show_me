import 'dart:convert';
import 'dart:io';

import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class EditProfileApi {
  static final EditProfileApi _singleton = EditProfileApi._internal();
  EditProfileApi._internal();

  static EditProfileApi get instance => _singleton;

  Future<Map> editProfile({
    required String name,
    required String phone,
    required String address,

    File? image,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "full_name": name,
        "phone_number": phone,
        "address": address,
      });
      if (image != null && await File(image.path).exists()) {
        data.files.add(
          MapEntry('avatar', await MultipartFile.fromFile(image.path)),
        );
      }
      Response response = await putHttp(EndPoints.editProfile(), data);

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
