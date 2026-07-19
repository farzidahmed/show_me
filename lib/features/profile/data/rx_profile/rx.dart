import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/profile/data/rx_profile/api.dart';
import 'package:claradonaldson_app/features/profile/model/profile_response.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';

import 'package:rxdart/streams.dart';

import '../../../../../../networks/rx_base.dart';

final class GetProfileRx extends RxResponseInt<ProfileResponse> {
  String? profileImage;
  GetProfileRx({required super.empty, required super.dataFetcher});

  ValueStream get getProfileStream => dataFetcher.stream;
  final api = GetProfileApi.instance;

  Future<bool> getProfile() async {
    try {
      final data = await api.getProfile();
      handleSuccessWithReturn(data);
      profileImage = data.data?.avatar ?? "";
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
        ToastUtil.showLongToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
