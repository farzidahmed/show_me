import 'package:claradonaldson_app/helpers/auth_service.dart';
import 'package:claradonaldson_app/networks/dio/dio.dart';

import '../constants/app_constants.dart';
import '../helpers/di.dart';

Future<void> totalDataClean() async {
  await appData.remove(kKeyAccessToken);
  await appData.write(kKeyIsLoggedIn, false);
  DioSingleton.instance.clear();
  await AuthService().signOut();
  // await appData.write(kKeyRole, '');
}
