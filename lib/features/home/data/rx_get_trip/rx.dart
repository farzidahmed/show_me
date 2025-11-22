import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/home/data/rx_get_trip/api.dart';
import 'package:claradonaldson_app/features/home/model/get_trip_response.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../../networks/rx_base.dart';

final class GetTripRx extends RxResponseInt<GetTripResponse> {
  GetTripRx({required super.empty, required super.dataFetcher});

  ValueStream get getTripStream => dataFetcher.stream;
  final api = GetTripApi.instance;
  List<Datum> allTrips = [];

  Future<bool> getTrip({required String status}) async {
    try {
      final data = await api.getTrip(status: status);

      // পুরানো ওই status-এর ডেটা ক্লিয়ার করবো
      allTrips.removeWhere((trip) => trip.status == status);

      // নতুন ডেটা add করবো
      allTrips.addAll(data.data ?? []);

      // এবার Stream-এ পূর্ণ trip-list পাঠাবো
      final mergedResponse = GetTripResponse(
        success: true,
        message: data.message,
        data: allTrips,
      );

      /// final data = await api.getTrip(status: status);
      handleSuccessWithReturn(mergedResponse);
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
