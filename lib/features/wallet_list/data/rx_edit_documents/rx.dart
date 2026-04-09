// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:claradonaldson_app/features/wallet_list/data/rx_edit_documents/api.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../networks/rx_base.dart';

final class EditDocumentsRx extends RxResponseInt<Map> {
  String? errorMessage;

  final api = EditDocumentsApi.instance;

  EditDocumentsRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> editDocuments({
    required String title,
    required String number,
    required String issueDate,
    required String expiryDate,
    required String location,
    required String notes,
    required int id,
    File? file,
  }) async {
    try {
      final data = await api.editDocuments(
        title: title,
        number: number,
        issueDate: issueDate,
        expiryDate: expiryDate,
        location: location,
        notes: notes,
        id: id,
        file: file,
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
      if (error.response!.statusCode == 400 ||
          error.response?.statusCode == 404) {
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
