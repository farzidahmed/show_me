import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/trip_details/data/rx_get_booking_details/api.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_details.response.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../../networks/rx_base.dart';

final class GetBookingDetailsRx
    extends RxResponseInt<GetBookingDetailsResponse> {
  int? tripId;
  GetBookingDetailsRx({
    required super.empty,
    required super.dataFetcher,
    this.tripId,
  });

  ValueStream get getTripDetailsStream => dataFetcher.stream;
  final api = GetBookingDetailsApi.instance;

  Future<bool> getBooking({required int id}) async {
    try {
      final data = await api.getBooking(id: id);
      handleSuccessWithReturn(data);
      tripId = data.data?.trip ?? 0;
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
        ToastUtil.showSuccessMessage(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
