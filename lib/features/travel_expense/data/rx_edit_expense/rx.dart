import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/travel_expense/data/rx_edit_expense/api.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class EditExpenseRx extends RxResponseInt<Map> {
  EditExpenseRx({required super.empty, required super.dataFetcher});

  ValueStream get getCartStream => dataFetcher.stream;
  final api = EditExpenseApi.instance;

  Future<bool> editExpense({
    required String title,
    required String ammount,
    required String currency,
    required String date,
    required String paidBY,
    required String description,
    required int tripId,
    required int expenseId,
    required List<String> splite,
  }) async {
    try {
      final data = await api.editExpense(
        title: title,
        ammount: ammount,
        currency: currency,
        date: date,
        paidBY: paidBY,
        description: description,

        splite: splite,
        tripId: tripId,
        expenseId: expenseId,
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
