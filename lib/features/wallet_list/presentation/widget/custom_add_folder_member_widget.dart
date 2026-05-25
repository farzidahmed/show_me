import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
import 'package:claradonaldson_app/features/wallet_list/model/person_response_wallet.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_seleted_person_widget.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAddFolderMemeberWidget extends StatefulWidget {
  const CustomAddFolderMemeberWidget({super.key, required this.members});

  final List<String> members;

  @override
  State<CustomAddFolderMemeberWidget> createState() =>
      _CustomAddFolderMemeberWidgetState();
}

class _CustomAddFolderMemeberWidgetState
    extends State<CustomAddFolderMemeberWidget> {
  final _searchController = TextEditingController();
  int? selectedPersonId; // ✅ selected person track করার জন্য

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // CLOSE ICON
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(Icons.close),
              ),
            ),

            UIHelper.verticalSpace(12.h),
            Text(
              "Name",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            CustomFormField(
              hintText: "Add new member",
              controller: _searchController,
            ),
            UIHelper.verticalSpace(20.h),

            StreamBuilder(
              stream: getPersonRx.getTripDetailsStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapShot.hasData) {
                  PersonResponseWallet response = snapShot.data;

                  if (response.data == null || response.data!.isEmpty) {
                    return Center(
                      child: Text(
                        "No members found",
                        style: TextFontStyle.headline14w400c3D4040sfPro
                            .copyWith(color: AppColor.c6C757D),
                      ),
                    );
                  }

                  return ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: response.data?.length,
                    itemBuilder: (context, index) {
                      final data = response.data?[index];
                      final isSelected = selectedPersonId == data?.id;

                      return Padding(
                        padding: EdgeInsets.only(right: 12.w, bottom: 8.h),
                        child: CustomSeletedPersonWidget(
                          title: data?.name ?? "",
                          // ✅ selected হলে আলাদা color
                          bg: isSelected ? AppColor.c2C3E50 : AppColor.cEEF1F5,
                          borderColor:
                              isSelected
                                  ? Colors.transparent
                                  : AppColor.cE2E5F0,
                          textStyleColor:
                              isSelected ? AppColor.cFFFFFF : AppColor.c1A1A1A,
                          charecter: data?.firstWord ?? "",
                          onTap: () {
                            setState(() {
                              // ✅ আবার tap করলে deselect হবে
                              if (selectedPersonId == data?.id) {
                                selectedPersonId = null;
                              } else {
                                selectedPersonId = data?.id;
                              }
                            });
                          },
                          onLongPress: () {},
                        ),
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),

            UIHelper.verticalSpace(20.h),

            // SAVE BUTTON
            // GestureDetector(
            //   onTap: () {
            //     // ✅ name empty চেক
            //     if (_searchController.text.trim().isEmpty) {
            //       ToastUtil.showLongToast("Please enter a member name");
            //       return;
            //     }

            //     addPersonRx
            //         .addMember(name: _searchController.text.trim())
            //         .waitingForSucess()
            //         .then((success) {
            //           if (success) {
            //             ToastUtil.showLongToast("Member Added successfully");
            //             getPersonRx.getPerson();
            //             NavigationService.goBack;
            //           }
            //         });
            //   },
            //   child: Align(
            //     alignment: Alignment.centerRight,
            //     child: Container(
            //       width: 174.w,
            //       alignment: Alignment.center,
            //       padding: EdgeInsets.symmetric(
            //         horizontal: 32.w,
            //         vertical: 18.h,
            //       ),
            //       decoration: BoxDecoration(
            //         color: AppColor.c2C3E50,
            //         borderRadius: BorderRadius.circular(12.r),
            //       ),
            //       child: Center(
            //         child: Text(
            //           textAlign: TextAlign.center,
            //           "Save Members",
            //           style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
            //             color: AppColor.cFFFFFF,
            //             fontSize: 14,
            //           ),
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
            CustomAddButtonWIdget(
              onTap: () {
                if (_searchController.text.trim().isEmpty) {
                  ToastUtil.showLongToast("Please enter a member name");
                  return;
                }

                addPersonRx
                    .addMember(name: _searchController.text.trim())
                    .waitingForSucess()
                    .then((success) {
                      if (success) {
                        ToastUtil.showLongToast("Member Added successfully");
                        getPersonRx.getPerson();
                        NavigationService.goBack;
                      }
                    });
              },
              buttonName: "Save Members",
            ),
          ],
        ),
      ),
    );
  }
}
