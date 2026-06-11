import 'dart:io';

import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/iamge_picker.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/edit_profile/presentation/widget/custom_profile_image_picker_widget.dart';
import 'package:claradonaldson_app/features/profile/model/profile_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _areaController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _areaController.dispose();
    super.dispose();
  }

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
            Text(
              "Edit Profile",
              style: TextFontStyle.headline20w600c1A1A1AsfPro,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
        child: StreamBuilder(
          stream: getProfileRx.getProfileStream,
          builder: (context, snapShot) {
            if (snapShot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapShot.hasData) {
              ProfileResponse response = snapShot.data;
              _nameController.text = response.data?.fullName ?? '';
              _emailController.text = response.data?.email ?? '';
              _phoneController.text = response.data?.phoneNumber ?? '';
              _areaController.text = response.data?.address ?? '';
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileImagePicker(
                    imageNotifier: imagePath,
                    placeholderUrl:
                        response.data?.avatar?.isNotEmpty == true
                            ? response.data!.avatar!
                            : "https://media.istockphoto.com/id/2221915585/vector/grey-avatar-icon-user-avatar-photo-icon-social-media-user-icon-vector.jpg?s=612x612&w=0&k=20&c=9CObBqL8r65oVfHE4hyEqpyb8FwK7VfDqF1qXD5YMz4=",
                    onTap: () {
                      showPickImageBottomSheet(context, imagePath);
                    },
                  ),
                  UIHelper.verticalSpaceSemiLarge,
                  // Text("name"),
                  CustomFormField(
                    fillColor: AppColor.cFFFFFF,
                    controller: _nameController,
                    hintText: "Enter your name",
                    hintTextStyle: TextFontStyle.headline16w200cA0A4B8sfPro
                        .copyWith(fontSize: 14.sp, color: AppColor.c6C757D),
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  CustomFormField(
                    isRead: true,
                    fillColor: AppColor.cFFFFFF,
                    controller: _emailController,
                    hintText: "Enter your email",
                    hintTextStyle: TextFontStyle.headline16w200cA0A4B8sfPro
                        .copyWith(fontSize: 14.sp, color: AppColor.c6C757D),
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  CustomFormField(
                    fillColor: AppColor.cFFFFFF,
                    controller: _phoneController,
                    hintText: "Enter your phone number",
                    hintTextStyle: TextFontStyle.headline16w200cA0A4B8sfPro
                        .copyWith(fontSize: 14.sp, color: AppColor.c6C757D),
                  ),

                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  // UIHelper.verticalSpaceMedium,
                  // CustomFormField(
                  //   fillColor: AppColor.cFFFFFF,
                  //   controller: _areaController,
                  //   hintText: "Enter you area",
                  //   hintTextStyle: TextFontStyle.headline16w200cA0A4B8sfPro
                  //       .copyWith(fontSize: 14.sp, color: AppColor.c6C757D),
                  // ),
                  UIHelper.verticalSpace(40.h),
                  CustomButton(
                    onTap: () {
                      editProfileRx
                          .editProfile(
                            name: _nameController.text,
                            phone: _phoneController.text,
                            address: _areaController.text,
                            image:
                                imagePath.value != null
                                    ? File(imagePath.value!.path)
                                    : null,
                          )
                          .waitingForSucess()
                          .then((success) {
                            if (success) {
                              NavigationService.goBack;
                              getProfileRx.getProfile();
                            }
                          });
                    },
                    btnName: "Save Changes",
                    borderRadius: 100.r,
                  ),
                ],
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
