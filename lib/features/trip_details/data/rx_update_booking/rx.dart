import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_update_booking/api.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class UpdateBookingRx extends RxResponseInt<Map> {
  UpdateBookingRx({required super.empty, required super.dataFetcher});

  ValueStream get getCartStream => dataFetcher.stream;
  final api = UpdateBookingApi.instance;

  Future<bool> updateBooking({
    required String bookingName,
    required String date,
    required String startTime,
    required String endTime,
    required String location,
    required String confirmationNumber,
    required String travel,
    required String destination,
    required int id,
  }) async {
    try {
      final data = await api.updateBooking(
        bookingName: bookingName,
        date: date,
        startTime: startTime,
        endTime: endTime,
        location: location,
        confirmationNumber: confirmationNumber,
        travel: travel,
        destination: destination,
        id: id,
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
