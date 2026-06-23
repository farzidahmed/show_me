// import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';

// import '../../constants/app_constants.dart';
// import '../../helpers/di.dart';
// import '../endpoints.dart';
// import 'log.dart';

// final class DioSingleton {
//   static final DioSingleton _singleton = DioSingleton._internal();
//   static CancelToken cancelToken = CancelToken();
//   DioSingleton._internal();

//   static DioSingleton get instance => _singleton;

//   late Dio dio;

//   void create() {
//     BaseOptions options = BaseOptions(
//       baseUrl: url,
//       connectTimeout: const Duration(milliseconds: 100000),
//       receiveTimeout: const Duration(milliseconds: 100000),
//       headers: {NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE},
//     );
//     dio = Dio(options)..interceptors.add(Logger());
//   }

//   // void update(String auth) {
//   //   if (kDebugMode) {
//   //     print("Dio update");
//   //   }

//   //   BaseOptions options = BaseOptions(
//   //     baseUrl: url,
//   //     responseType: ResponseType.json,
//   //     headers: {
//   //       NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE,
//   //       if (appData.read(kKeyIsLoggedIn))
//   //         NetworkConstants.AUTHORIZATION: "Bearer $auth",
//   //     },
//   //     connectTimeout: const Duration(milliseconds: 100000),
//   //     receiveTimeout: const Duration(milliseconds: 100000),
//   //   );
//   //   dio = Dio(options)..interceptors.add(Logger());
//   // }
//   void update(String auth) {
//     BaseOptions options = BaseOptions(
//       baseUrl: url,
//       responseType: ResponseType.json,
//       headers: {
//         NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE,
//         NetworkConstants.AUTHORIZATION: "Bearer $auth",
//       },
//       connectTimeout: const Duration(milliseconds: 100000),
//       receiveTimeout: const Duration(milliseconds: 100000),
//     );

//     dio = Dio(options)..interceptors.add(Logger());
//   }

//   void updateLanguage(String countryCode) {
//     if (kDebugMode) {
//       print("Dio update $countryCode");
//     }
//     BaseOptions options = BaseOptions(
//       baseUrl: url,
//       responseType: ResponseType.json,
//       headers: {
//         NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE,
//         NetworkConstants.AUTHORIZATION:
//             "Bearer ${appData.read(kKeyAccessToken)}",
//       },
//       connectTimeout: const Duration(milliseconds: 100000),
//       receiveTimeout: const Duration(milliseconds: 100000),
//     );
//     dio = Dio(options)..interceptors.add(Logger());
//   }
// }

// Future<Response> postHttp(String path, [dynamic data]) => DioSingleton
//     .instance
//     .dio
//     .post(path, data: data, cancelToken: DioSingleton.cancelToken);

// Future<Response> putHttp(String path, [dynamic data]) => DioSingleton
//     .instance
//     .dio
//     .put(path, data: data, cancelToken: DioSingleton.cancelToken);
// Future<Response> patchHttp(String path, [dynamic data]) => DioSingleton
//     .instance
//     .dio
//     .patch(path, data: data, cancelToken: DioSingleton.cancelToken);

// Future<Response> getHttp(String path, [dynamic data]) =>
//     DioSingleton.instance.dio.get(path, cancelToken: DioSingleton.cancelToken);

// Future<Response> deleteHttp(String path, [dynamic data]) => DioSingleton
//     .instance
//     .dio
//     .delete(path, data: data, cancelToken: DioSingleton.cancelToken);

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../constants/app_constants.dart';
import '../../helpers/di.dart';
import '../endpoints.dart';
import 'log.dart';

final class DioSingleton {
  static final DioSingleton _singleton = DioSingleton._internal();
  static CancelToken cancelToken = CancelToken();
  DioSingleton._internal();

  static DioSingleton get instance => _singleton;

  late Dio dio;

  void create() {
    BaseOptions options = BaseOptions(
      baseUrl: url,
      connectTimeout: const Duration(milliseconds: 100000),
      receiveTimeout: const Duration(milliseconds: 100000),
      headers: {NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE},
    );

    dio = Dio(options);
    // dio.interceptors.add(Logger());
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
        filter: (options, args) {
          // don't print requests with uris containing '/posts'
          if (options.path.contains('/posts')) {
            return false;
          }
          // don't print responses with unit8 list data
          return !args.isResponse || !args.hasUint8ListData;
        },
      ),
    );
  }

  /// ✅ FIXED: Dio recreate না করে শুধু header update হবে
  void update(String auth) {
    if (kDebugMode) {
      print("Dio update with token: $auth");
    }

    dio.options.headers[NetworkConstants.AUTHORIZATION] = "Bearer $auth";
  }

  /// ✅ FIXED: Language update এও Dio recreate হবে না
  void updateLanguage(String countryCode) {
    if (kDebugMode) {
      print("Dio update language: $countryCode");
    }

    dio.options.headers[NetworkConstants.AUTHORIZATION] =
        "Bearer ${appData.read(kKeyAccessToken)}";
  }

  void clear() {
    dio.options.headers.remove(NetworkConstants.AUTHORIZATION);
  }
}

Future<Response> postHttp(String path, [dynamic data]) => DioSingleton
    .instance
    .dio
    .post(path, data: data, cancelToken: DioSingleton.cancelToken);

Future<Response> putHttp(String path, [dynamic data]) => DioSingleton
    .instance
    .dio
    .put(path, data: data, cancelToken: DioSingleton.cancelToken);

Future<Response> patchHttp(String path, [dynamic data]) => DioSingleton
    .instance
    .dio
    .patch(path, data: data, cancelToken: DioSingleton.cancelToken);

Future<Response> getHttp(String path, [dynamic data]) =>
    DioSingleton.instance.dio.get(path, cancelToken: DioSingleton.cancelToken);

Future<Response> deleteHttp(String path, [dynamic data]) => DioSingleton
    .instance
    .dio
    .delete(path, data: data, cancelToken: DioSingleton.cancelToken);
