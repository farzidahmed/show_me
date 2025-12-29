// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/add_to_do_list/data/rx_delete_trip/api.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';

final class DeleteTodoRx extends RxResponseInt<Map> {
  final api = DeleteTodoApi.instance;

  DeleteTodoRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> deleteTodo({required int id}) async {
    try {
      final data = await api.deleteTodo(id: id);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  void handleSuccessWithReturn(data) {
    appData.write(kKeyIsLoggedIn, false);
    totalDataClean();
    dataFetcher.sink.add(data);
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 401) {
        ToastUtil.showErrorMessage(error.response!.data["message"]);
      } else {
        ToastUtil.showErrorMessage(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
