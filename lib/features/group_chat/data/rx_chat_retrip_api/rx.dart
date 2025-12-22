import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/group_chat/data/rx_chat_retrip_api/api.dart';
import 'package:claradonaldson_app/features/group_chat/model/chat_retrive_api.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../../networks/rx_base.dart';

final class GetChatRetriveRx extends RxResponseInt<ChatRetriveResponse> {
  //  String? asseignId;
  GetChatRetriveRx({required super.empty, required super.dataFetcher});

  ValueStream get getFatchPersonStream => dataFetcher.stream;
  final api = GetChatRetriveApi.instance;

  Future<bool> getChatRetrive({required int id}) async {
    try {
      final data = await api.getChatRetrive(id: id);
      //asseignId = data.data?[0].userId;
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
        appData.write(kKeyIsLoggedIn, false);
        NavigationService.navigateToReplacementUntil(Routes.loginScreen);
      } else {
        ToastUtil.showSuccessMessage(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
