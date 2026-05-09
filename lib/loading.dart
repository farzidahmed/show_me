import 'dart:developer';

import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:flutter/material.dart';

import 'constants/app_constants.dart';
import 'features/auth/presentation/login/login_screen.dart';
import 'features/navigation/presentation/navigation_screen.dart';
import 'helpers/di.dart';
import 'helpers/helpers_method.dart';
import 'networks/dio/dio.dart';
import 'splash_screen.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  @override
  void initState() {
    loadInitialData();
    initiInternetChecker();
    super.initState();
  }

  bool _isLoading = true;

  Future<void> loadInitialData() async {
    await setInitValue();

    log("Token: ${appData.read(kKeyAccessToken)}");

    bool isLoggedIn = appData.read(kKeyIsLoggedIn) ?? false;

    if (isLoggedIn) {
      final tokenData = appData.read(kKeyAccessToken);

      log("RAW TOKEN DATA => $tokenData");
      log("TOKEN TYPE => ${tokenData.runtimeType}");

      if (tokenData is String && tokenData.isNotEmpty) {
        DioSingleton.instance.update(tokenData);
      } else {
        log("Invalid token format, skipping Dio update");
      }
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const SplashScreen();
    } else {
      return appData.read(kKeyIsLoggedIn)
          ? const NavigationScreen()
          : const LoginScreen();
      // appData.read(kKeyIsFirstTime)
      //     ? OnboardingScreen()
      //     : appData.read(kKeyIsLoggedIn)
      //     ? const NavigationScreen()
      //     : const LoginScreen();
      // : const OnboardingScreen();
    }
  }
}
