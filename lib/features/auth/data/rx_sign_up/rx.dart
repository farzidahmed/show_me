// ignore_for_file: use_build_context_synchronously

import 'package:claradonaldson_app/features/auth/data/rx_sign_up/api.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../networks/rx_base.dart';

final class SignupRx extends RxResponseInt<Map> {
  String? errorMessage;
  String? savePass;
  String? otp;
  final api = SignupApi.instance;

  SignupRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final data = await api.signup(
        name: name,
        email: email,
        phone: phone,
        password: password,
      );
      handleSuccessWithReturn(data);
      savePass = password;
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
        final errors = error.response!.data['errors'];
        if (errors != null && errors is Map) {
          final message = (errors).values
              .expand((v) => v is List ? v : [v])
              .join('\n');
          ToastUtil.showLongToast(message);
        } else {
          ToastUtil.showLongToast(
            error.response!.data['message'] ?? 'An error occurred',
          );
        }
      } else if (error.response!.data['code'] == 403) {
        ToastUtil.showLongToast(error.response!.data['message']);
      } else {
        ToastUtil.showLongToast(error.response!.data['message']);
      }
    }
    dataFetcher.sink.addError(error);
    return false;
  }
}
