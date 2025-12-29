// ignore_for_file: use_build_context_synchronously

import 'package:claradonaldson_app/features/wallet_list/data/rx_add_member/api.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../networks/rx_base.dart';

final class AddPersonRx extends RxResponseInt<Map> {
  String? errorMessage;

  final api = AddPersonApi.instance;

  AddPersonRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> addMember({required String userId}) async {
    try {
      final data = await api.addMember(userId: userId);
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
        ToastUtil.showLongToast(errorMessage = error.response!.data['message']);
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
