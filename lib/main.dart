import 'dart:developer';
import 'dart:io';

import 'package:auto_animated/auto_animated.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/firebase_options.dart';
import 'package:claradonaldson_app/helpers/auth_service.dart';
import 'package:claradonaldson_app/helpers/notification_service.dart';
import 'package:claradonaldson_app/htmltest.dart';
import 'package:claradonaldson_app/loading.dart';
import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';

import 'constants/custome_theme.dart';
import 'helpers/all_routes.dart';
import 'helpers/di.dart';
import 'helpers/helpers_method.dart';
import 'helpers/navigation_service.dart';
import 'helpers/register_provider.dart';
import 'networks/dio/dio.dart';

Future<void> backgroundHandler(RemoteMessage message) async {}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init();
  // LocationService.requestPermissions();

  diSetUp();

  FirebaseMessaging.onBackgroundMessage(backgroundHandler);
  NotificationService().initNotification();
  final authService = AuthService();
  await authService.initializeGoogleSignIn();
  // initInternetChecker();
  Stripe.publishableKey =
      "pk_test_51RKXUyQwhEFKQj09m5N5AAhQvYZyvPJiR5EEeB5Sw1pcGNJ41eqPmmFQnRhvTUbimBolhGUlL0zvbwli9kiAmFx100ZGQGdyL1";
  //Publishable key = pk_test_51RIjcPRxSGdiBTnwlUIaKdMZWoDgnwEmHvrZYx5AJDPWwGbhsNFnXK2A9Fqmqu47Ts2Pzvp3tJ5VwD03uUMdO0BM00Ko0ajD2G
  await Stripe.instance.applySettings();
  DioSingleton.instance.create();
  try {
    if (Platform.isIOS) {
      // Check if running on a simulator
      if (Platform.environment.containsKey('SIMULATOR_DEVICE_NAME')) {
        log('Running on an iOS simulator. Skipping high refresh rate setting.');
        return;
      }
    }

    // Set high refresh rate for supported devices
    await FlutterDisplayMode.setHighRefreshRate();
    log('High refresh rate mode set successfully.');
  } catch (e) {
    log('Error setting high refresh rate: $e');
  }

  runApp(const MyApp());
  // runApp(
  //   DevicePreview(
  //     enabled: !kReleaseMode,
  //     builder: ((context) => const MyApp()),
  //   ),
  // );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    rotation();
    setInitValue();
    return MultiProvider(
      providers: providers,
      child: AnimateIfVisibleWrapper(
        showItemInterval: const Duration(milliseconds: 150),
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (bool didPop, dynamic result) async {
            // showMaterialDialog(context);
          },
          child: LayoutBuilder(
            builder: (context, constraints) {
              return const UtillScreenMobile();
            },
          ),
        ),
      ),
    );
  }
}

class UtillScreenMobile extends StatelessWidget {
  const UtillScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Show me',
          theme: ThemeData(
            primarySwatch: CustomTheme.kToDark,
            primaryColor: AppColor.primaryCOlor,
            useMaterial3: false,
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColor.scaffoldColor,
              elevation: 0,
              foregroundColor: AppColor.c000000,
            ),
            textSelectionTheme: const TextSelectionThemeData(
              cursorColor: AppColor.primaryCOlor,
            ),
            scaffoldBackgroundColor: AppColor.scaffoldColor,
          ),

          builder: (context, widget) {
            return MediaQuery(data: MediaQuery.of(context), child: widget!);
          },
          navigatorKey: NavigationService.navigatorKey,
          onGenerateRoute: RouteGenerator.generateRoute,
          home: Loading(),
        );
      },
    );
  }
}
