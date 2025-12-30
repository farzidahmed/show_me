import 'dart:developer';
import 'dart:io';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_trip_edit/api.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class EditTripRx extends RxResponseInt<Map> {
  EditTripRx({required super.empty, required super.dataFetcher});

  ValueStream get getCartStream => dataFetcher.stream;
  final api = EditTripAPi.instance;

  Future<bool> editTrip({
    required String tirpName,
    required String destination,
    required String startDate,
    required String endDate,
    required String description,
    required int id,

    File? image,
  }) async {
    try {
      final data = await api.editTrip(
        tirpName: tirpName,
        destination: destination,
        startDate: startDate,
        endDate: endDate,
        description: description,
        id: id,
        image: image,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 401) {
        totalDataClean();
        appData.write(kKeyIsLoggedIn, false);
        NavigationService.navigateToReplacementUntil(Routes.loginScreen);
      } else {
        ToastUtil.showErrorMessage(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
