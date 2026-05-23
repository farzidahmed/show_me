import 'dart:convert';
import 'dart:developer';

import 'package:claradonaldson_app/features/notification_screen/model/notification_model.dart';
import 'package:claradonaldson_app/features/terms_and_condition/model/terms_and_condition_response.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';
import 'package:claradonaldson_app/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';

final class NotificationApi {
  static final NotificationApi _singleton = NotificationApi._internal();
  NotificationApi._internal();

  static NotificationApi get instance => _singleton;

  Future<NotificationResponse> notification() async {
    try {
      Response response = await getHttp(EndPoints.notification());
      if (response.statusCode == 200) {
        final data = NotificationResponse.fromRawJson(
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
