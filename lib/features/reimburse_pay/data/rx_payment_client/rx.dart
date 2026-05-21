import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/reimburse_pay/data/rx_payment_client/api.dart';
import 'package:claradonaldson_app/features/travel_expense/data/rx_add_expense/api.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class PaymentRx extends RxResponseInt<Map> {
  String? clientSecret;
  String? paymentId;
  PaymentRx({
    required super.empty,
    required super.dataFetcher,
    this.clientSecret,
  });

  ValueStream get getCartStream => dataFetcher.stream;
  final api = PaymentApi.instance;

  Future<bool> paymentExpense({required int id}) async {
    try {
      final data = await api.paymentExpense(id: id);
      handleSuccessWithReturn(data);
      clientSecret = data['data']['client_secret'];
      paymentId = data['data']['payment_intent_id'];
      log("clientSecret>>>>>>>>>>>>>>>>>>>>>>>>>>>>>: $clientSecret");
      log("paymentId>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>: $paymentId");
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
