import 'dart:developer';

import 'package:claradonaldson_app/features/reimburse_pay/data/rx_reiburse_detials_api/api.dart';
import 'package:claradonaldson_app/features/reimburse_pay/model/expense_details_response.dart';
import 'package:claradonaldson_app/features/terms_and_condition/data/rx_terms_and_condition/api.dart';
import 'package:claradonaldson_app/features/terms_and_condition/model/terms_and_condition_response.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class ExpenseDetailsRx extends RxResponseInt<ExpenseDetailsResponse> {
  ExpenseDetailsRx({required super.empty, required super.dataFetcher});

  ValueStream get getExpenseDetailsStream => dataFetcher.stream;
  final api = ExpenseDetailsApi.instance;
  Future<bool> expenseDetails({required String expenseId}) async {
    try {
      final data = await api.expenseDetails(expenseId: expenseId);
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
        //appData.write(kKeyIsLoggedIn, false);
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
