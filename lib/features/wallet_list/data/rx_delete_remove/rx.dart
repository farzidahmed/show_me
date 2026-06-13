// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_delete_remove/api.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';

final class DeleteMembersRx extends RxResponseInt<Map> {
  final api = DeleteMembersApi.instance;

  DeleteMembersRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> deleteMembers({required String id}) async {
    try {
      final data = await api.deleteMembers(id: id);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      String errorMessage = "Something went wrong";
      if (error.response?.data != null && error.response!.data is Map) {
        errorMessage = error.response!.data["message"] ?? errorMessage;
      } else if (error.response?.statusMessage != null) {
        errorMessage = error.response!.statusMessage!;
      }
      ToastUtil.showErrorMessage(errorMessage);
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
