import 'dart:developer';

import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/profile/model/profile_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 12.w,
          children: [
            GestureDetector(
              onTap: () {
                NavigationService.goBack;
              },
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 16.w),
            ),
            Text("Settings", style: TextFontStyle.headline20w600c1A1A1AsfPro),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StreamBuilder(
              stream: getProfileRx.getProfileStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return SizedBox.shrink();
                } else if (snapShot.hasData) {
                  ProfileResponse response = snapShot.data;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                        child: CustomNetworkImage(
                          width: 96.w,
                          height: 96.h,
                          borderRadius: 100.r,
                          urls:
                              response.data?.avatar?.isNotEmpty == true
                                  ? response.data!.avatar!
                                  : "https://media.istockphoto.com/id/2221915585/vector/grey-avatar-icon-user-avatar-photo-icon-social-media-user-icon-vector.jpg?s=612x612&w=0&k=20&c=9CObBqL8r65oVfHE4hyEqpyb8FwK7VfDqF1qXD5YMz4=",

                          //   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVQuPfbzo4ZVuWBAr-zXFgaIAIqlwkAnrDkA&s",
                        ),
                      ),
                      UIHelper.verticalSpaceSmall,
                      Center(
                        child: Text(
                          "${response.data?.fullName ?? ""}",
                          style: TextFontStyle.headline18w600c1A1A1AsfPro,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            CustomProfileTileWidget(
              titile: "Edit Profile",
              img: Assets.icons.editIcon4,
              isArrow: true,
              ontap: () {
                NavigationService.navigateTo(Routes.editProfileScreen);
              },
            ),
            UIHelper.verticalSpaceMedium,
            CustomProfileTileWidget(
              titile: "Change Password",
              img: Assets.icons.lockIcons,
              isArrow: true,
              ontap: () {
                NavigationService.navigateTo(Routes.changePassword);
              },
            ),
            UIHelper.verticalSpaceMedium,
            CustomProfileTileWidget(
              titile: "Notifications",
              img: Assets.icons.notificationIcons,
              isArrow: true,
              ontap: () {
                NavigationService.navigateTo(Routes.notificationScreen);
              },
            ),
            UIHelper.verticalSpaceMedium,
            CustomProfileTileWidget(
              titile: "Help & Support",
              img: Assets.icons.headPhoneIcons,
              isArrow: true,
              ontap: () {
                NavigationService.navigateTo(Routes.helpAndSupportScreen);
              },
            ),
            UIHelper.verticalSpaceMediumLarge,
            Divider(thickness: 1, color: AppColor.c87ADB7),
            UIHelper.verticalSpaceMediumLarge,
            Text(
              "Legal",
              style: TextFontStyle.headline18w600c1A1A1AsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            CustomProfileTileWidget(
              titile: "Privacy Policy",
              img: Assets.icons.privacyPolicyIcons,
              isArrow: true,
              ontap: () {
                NavigationService.navigateTo(Routes.privecyPolicyScreen);
              },
            ),
            UIHelper.verticalSpaceMedium,
            CustomProfileTileWidget(
              titile: "Terms & Conditions",
              img: Assets.icons.teamrsIcons,
              isArrow: true,
              ontap: () {
                NavigationService.navigateTo(Routes.termdAndConditionScreen);
              },
            ),
            UIHelper.verticalSpaceMediumLarge,
            Divider(thickness: 1, color: AppColor.c87ADB7),
            UIHelper.verticalSpaceMediumLarge,
            CustomProfileTileWidget(
              titile: "Log Out",
              img: Assets.icons.logOutIcons2,
              color: AppColor.cFF5C5C,
              ontap: () {
                showCustomDialog(
                  context: context,
                  titile: 'Log Out?',
                  subTitile: 'Are you sure you want to log out?',
                  confirmButtonName: 'Yes, Log Out',
                  cancleButtonName: 'No, Cancel',
                  img: '',
                  yesTap: () {
                    appData.write(kKeyIsLoggedIn, false);
                    logoutRX
                        .logOut(refreshToken: loginRx.refreshToken ?? "")
                        .waitingForSucess()
                        .then((sucess) {
                          if (sucess) {
                            appData.write(kKeyIsLoggedIn, false);
                            ToastUtil.showLongToast("Log out successfully");
                            NavigationService.navigateToReplacementUntil(
                              Routes.loginScreen,
                            );
                          }
                        });
                  },
                  noTap: () {
                    NavigationService.goBack;
                  },
                );
              },
            ),
            UIHelper.verticalSpaceMedium,
            CustomProfileTileWidget(
              titile: "Delete Account",
              img: Assets.icons.deleteIcons,
              color: AppColor.cFF5C5C,
              ontap: () {
                showCustomDialog(
                  context: context,
                  titile: 'Delete?',
                  subTitile: 'Are you sure you want to delete?',
                  confirmButtonName: 'Yes, Delete Account',
                  cancleButtonName: 'No, Cancel',
                  img: '',
                  yesTap: () {
                    deleteAccountRx.deleteAccount().waitingForSucess().then((
                      sucess,
                    ) {
                      if (sucess) {
                        appData.write(kKeyIsLoggedIn, false);
                        // log(
                        //   'Token out+++++++++++++++++++ ${appData.remove(kKeyAccessToken)}',
                        // );
                        if (appData.remove(kKeyAccessToken) == true) {
                          log("Remove token");
                        }
                        ToastUtil.showLongToast("Delete your account ");
                        NavigationService.navigateToReplacementUntil(
                          Routes.loginScreen,
                        );
                      }
                    });
                  },
                  noTap: () {
                    NavigationService.goBack;
                  },
                );
              },
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceSemiLarge,
          ],
        ),
      ),
    );
  }
}

class CustomProfileTileWidget extends StatelessWidget {
  final String titile;
  final String img;
  final bool? isArrow;
  final Color? color;
  final VoidCallback ontap;
  const CustomProfileTileWidget({
    super.key,
    required this.titile,
    required this.img,
    this.isArrow,
    this.color,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.h),
        decoration: BoxDecoration(
          color: AppColor.cFFFFFF,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColor.c87ADB7),
        ),
        child: Row(
          spacing: 12.w,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(img, width: 24.w),
            Expanded(
              child: Text(
                titile,
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: color ?? AppColor.c6C757D,
                ),
              ),
            ),
            if (isArrow == true)
              SvgPicture.asset(Assets.icons.arrowRightIcons, width: 24.w),
          ],
        ),
      ),
    );
  }
}
