import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
import 'package:claradonaldson_app/features/wallet_list/model/person_response_wallet.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_seleted_person_widget.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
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

            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            Text(
              "Name",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpaceSmall,
            CustomFormField(
              hintText: "Add new member",
              controller: _searchController,
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,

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
                        padding: EdgeInsets.only(bottom: 8.h),
                        child: CustomSeletedPersonWidget(
                          editTap: () {
                            NavigationService.goBack;
                            showEditMemberDialog(
                              context: context,
                              initialName: data?.name ?? "",
                              memberId: data?.id ?? 0,
                            );
                          },
                          closeTap: () {
                            // showMemberDialog(
                            //   context: context,
                            //   titile:
                            //       'Are you sure you want to remove this member from the wallet?',
                            //   subTitile: '',
                            //   confirmButtonName: '',
                            //   cancleButtonName: 'Cancel',
                            //   img: '',
                            //   noTap: () {
                            //     NavigationService.goBack;
                            //   },
                            //   yesTap: () {
                            //     deleteMembersRx
                            //         .deleteMembers(id: data?.id.toString() ?? "")
                            //         .waitingForSucess()
                            //         .then((success) {
                            //           if (success) {
                            //             NavigationService.goBack;
                            //             ToastUtil.showLongToast("Remove Members");
                            //             getMembersRx.getMembers();
                            //           }
                            //         });
                            //   },
                            // );
                            NavigationService.goBack;
                            showCustomDialog(
                              context: context,
                              titile: 'Remove member?',
                              subTitile:
                                  'Are you sure you want to remove this member from the wallet?',
                              confirmButtonName: 'Yes, Remove Member',
                              cancleButtonName: 'No, Cancel',
                              img: '',
                              yesTap: () {
                                deleteMembersRx
                                    .deleteMembers(
                                      id: data?.id.toString() ?? "",
                                    )
                                    .waitingForSucess()
                                    .then((success) {
                                      if (success) {
                                        NavigationService.goBack;
                                        ToastUtil.showLongToast(
                                          "Remove Members",
                                        );
                                        getPersonRx.getPerson();
                                        //   getMembersRx.getMembers();
                                      }
                                    });
                              },
                              noTap: () {
                                NavigationService.goBack;
                              },
                            );
                          },
                          title: data?.name ?? "",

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
                              if (selectedPersonId == data?.id) {
                                selectedPersonId = null;
                              } else {
                                selectedPersonId = data?.id;
                              }
                            });
                          },
                          onLongPress: () {},
                          isCloseIcon: true,
                        ),
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),

            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,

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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            //       width: 176.w,
            //       alignment: Alignment.center,
            //       padding: EdgeInsets.symmetric(
            //         horizontal: 32.w,
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            //         vertical: 16.h,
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
