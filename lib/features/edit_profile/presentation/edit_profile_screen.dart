import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/iamge_picker.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/edit_profile/presentation/widget/custom_profile_image_picker_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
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
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 20.w),
            ),
            Text(
              "Edit Profile",
              style: TextFontStyle.headline20w600c1A1A1AsfPro,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 20.w),
        child: Column(
          children: [
            ProfileImagePicker(
              imageNotifier: imagePath,
              placeholderUrl:
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVQuPfbzo4ZVuWBAr-zXFgaIAIqlwkAnrDkA&s",
              onTap: () {
                showPickImageBottomSheet(context, imagePath);
              },
            ),
            UIHelper.verticalSpace(32.h),
            CustomFormField(
              fillColor: AppColor.cFFFFFF,
              controller: _nameController,
              hintText: "Enter you name",
              hintTextStyle: TextFontStyle.headline16w200cA0A4B8sfPro.copyWith(
                fontSize: 14.sp,
                color: AppColor.c6C757D,
              ),
            ),
            UIHelper.verticalSpace(12.h),
            CustomFormField(
              fillColor: AppColor.cFFFFFF,
              controller: _emailController,
              hintText: "Enter you email",
              hintTextStyle: TextFontStyle.headline16w200cA0A4B8sfPro.copyWith(
                fontSize: 14.sp,
                color: AppColor.c6C757D,
              ),
            ),
            UIHelper.verticalSpace(12.h),
            CustomFormField(
              fillColor: AppColor.cFFFFFF,
              controller: _phoneController,
              hintText: "Enter you number",
              hintTextStyle: TextFontStyle.headline16w200cA0A4B8sfPro.copyWith(
                fontSize: 14.sp,
                color: AppColor.c6C757D,
              ),
            ),
            UIHelper.verticalSpace(12.h),
            CustomFormField(
              fillColor: AppColor.cFFFFFF,
              controller: _areaController,
              hintText: "Enter you area",
              hintTextStyle: TextFontStyle.headline16w200cA0A4B8sfPro.copyWith(
                fontSize: 14.sp,
                color: AppColor.c6C757D,
              ),
            ),

            UIHelper.verticalSpace(40.h),
            CustomButton(
              onTap: () {},
              btnName: "Save Changes",
              borderRadius: 100.r,
            ),
          ],
        ),
      ),
    );
  }
}
