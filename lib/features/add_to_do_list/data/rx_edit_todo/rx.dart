// ignore_for_file: use_build_context_synchronously

import 'package:claradonaldson_app/features/add_to_do_list/data/rx_edit_todo/api.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../networks/rx_base.dart';

final class EditTodosRx extends RxResponseInt<Map> {
  String? errorMessage;

  final api = EditTodosApi.instance;

  EditTodosRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> editTodos({
    required String title,
    required String dueDdate,
    required String assignedTo,
    required String notes,
    required int id,
  }) async {
    try {
      final data = await api.editTodos(
        title: title,
        dueDdate: dueDdate,
        assignedTo: assignedTo,
        notes: notes,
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
