import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/booking_details/data/rx_edit_booking/api.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class EditBookingRx extends RxResponseInt<Map> {
  EditBookingRx({required super.empty, required super.dataFetcher});

  ValueStream get getCartStream => dataFetcher.stream;
  final api = EditBookingApi.instance;

  Future<bool> editBookingTrip({
    required String bookingName,
    required String date,
    required String destination,
    required String startTime,
    required String endTime,
    String? endDate,
    required String confirmationNumber,
    required String travelNotes,
    required int id,
  }) async {
    try {
      final data = await api.editBookingTrip(
        bookingName: bookingName,
        startDate: date,
        destination: destination,
        startTime: startTime,
        endTime: endTime,
        endDate: endDate,
        confirmationNumber: confirmationNumber,
        travelNotes: travelNotes,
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
      } else if (error.response!.statusCode == 400 ||
          error.response!.statusCode == 404) {
        ToastUtil.showLongToast(error.response!.data['message']);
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
