// ignore_for_file: use_build_context_synchronously

import 'package:claradonaldson_app/features/auth/data/rx_google_login/api.dart';
import 'package:claradonaldson_app/features/auth/model/login_respones.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../constants/app_constants.dart';
import '../../../../../../helpers/di.dart';
import '../../../../../../networks/rx_base.dart';

final class SocialLoginRx extends RxResponseInt<LoginResponse> {
  String? errorMessage;
  final api = SocialLoginApi.instance;

  SocialLoginRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> socialLogin({required String token}) async {
    try {
      // final data = await api.login(id: id);
      // handleSuccessWithReturn(data);
      final data = await api.socialLogin(token: token);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(LoginResponse data) {
    appData.write(kKeyAccessToken, data.data?.access ?? "");
    appData.write(kKeyIsLoggedIn, true);
    String token = appData.read(kKeyAccessToken);
    DioSingleton.instance.update(token);
    dataFetcher.sink.add(data);
    return data;
  }

  @override
  handleErrorWithReturn(error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        errorMessage = error.response!.data['message'];
        ToastUtil.showLongToast(errorMessage ?? "");
      } else if (error.response!.data['code'] == 403) {
        errorMessage = error.response!.data['message'];
        ToastUtil.showLongToast(errorMessage ?? "");
      } else if (error.response!.data['code'] == 401) {
        errorMessage = error.response!.data['message'];
        ToastUtil.showLongToast(errorMessage ?? "");
      } else {
        errorMessage = error.response!.data['message'];
        ToastUtil.showLongToast(errorMessage ?? "");
      }
    }
    // log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
