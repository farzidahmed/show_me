// ignore_for_file: use_build_context_synchronously

import 'package:claradonaldson_app/features/wallet_list/data/rx_edit_member/api.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../networks/rx_base.dart';

final class EditPersonRx extends RxResponseInt<Map> {
  String? errorMessage;

  final api = EditPersonApi.instance;

  EditPersonRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> editMember({required int id, required String name}) async {
    try {
      final data = await api.editMember(id: id, name: name);
      handleSuccessWithReturn(data);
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
    dataFetcher.sink.addError(error);
    return false;
  }
}
