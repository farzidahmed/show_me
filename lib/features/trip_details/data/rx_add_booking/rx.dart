// ignore_for_file: use_build_context_synchronously

import 'package:claradonaldson_app/features/trip_details/data/rx_add_booking/api.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../networks/rx_base.dart';

final class AddBookingRx extends RxResponseInt<Map> {
  String? errorMessage;

  final api = AddBookingApi.instance;

  AddBookingRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> addBooking({
    required String bookingName,
    required String date,
    required String destination,
    required String startTime,
    String? endTime,
    String? endDate,
    String? confirmationNumber,
    String? travelNotes,
    required int id,
  }) async {
    try {
      final data = await api.addBooking(
        bookingName: bookingName,
        date: date,
        destination: destination,
        startTime: startTime,
        endTime: endTime,
        endDate: endDate,
        confirmationNumber: confirmationNumber,
        travelNotes: travelNotes,
        id: id,
      );
      handleSuccessWithReturn(data);
      // otp = data['data']['otp'].toString();
      // log(" otp>>>>>>>>>>>>>>>>>>>>>>>> $otp");

      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        final errorData = error.response!.data['data'];
        if (errorData != null && errorData is Map) {
          final message = errorData.values
              .expand((v) => v is List ? v : [v])
              .join('\n');
          ToastUtil.showLongToast(errorMessage = message);
        } else {
          ToastUtil.showLongToast(errorMessage = error.response!.data['message']);
        }
      } else if (error.response!.data['code'] == 403) {
        ToastUtil.showLongToast(errorMessage = error.response!.data['message']);
      } else {
        ToastUtil.showLongToast(errorMessage = error.response!.data['message']);
      }
    }
    
    // log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
