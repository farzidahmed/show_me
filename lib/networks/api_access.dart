import 'package:claradonaldson_app/features/auth/data/rx_forget_password/rx.dart';
import 'package:claradonaldson_app/features/auth/data/rx_login/rx.dart';
import 'package:claradonaldson_app/features/auth/data/rx_sign_up/rx.dart';
import 'package:claradonaldson_app/features/auth/data/rx_verify_otp/rx.dart';
import 'package:claradonaldson_app/features/auth/data/user_verify/rx_user_verify/rx.dart';
import 'package:claradonaldson_app/features/auth/model/login_respones.dart';
import 'package:claradonaldson_app/features/change_password/data/rx_change_password/rx.dart';
import 'package:claradonaldson_app/features/edit_profile/data/rx_edit_profile/rx.dart';
import 'package:claradonaldson_app/features/profile/data/rx_delete_account/rx.dart';
import 'package:claradonaldson_app/features/profile/data/rx_log_out/rx.dart';
import 'package:claradonaldson_app/features/profile/data/rx_profile/rx.dart';
import 'package:claradonaldson_app/features/profile/model/profile_response.dart';
import 'package:rxdart/rxdart.dart';

SignupRx signupRx = SignupRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
UserVerifyOtpRx verifyOtpRx = UserVerifyOtpRx(
  empty: LoginResponse(),
  dataFetcher: BehaviorSubject<LoginResponse>(),
);
LoginRx loginRx = LoginRx(
  empty: LoginResponse(),
  dataFetcher: BehaviorSubject<LoginResponse>(),
);
ForgetPassRx forgetPassRx = ForgetPassRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
VerifyForgetPassOtpRx verifyForgetPassOtpRx = VerifyForgetPassOtpRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
LogoutRX logoutRX = LogoutRX(empty: {}, dataFetcher: BehaviorSubject<Map>());
GetProfileRx getProfileRx = GetProfileRx(
  empty: ProfileResponse(),
  dataFetcher: BehaviorSubject<ProfileResponse>(),
);
EditProfileRx editProfileRx = EditProfileRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
ChangePassRx changePassRx = ChangePassRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
DeleteAccountRx deleteAccountRx = DeleteAccountRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
