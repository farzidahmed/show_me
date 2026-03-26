import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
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
  //bool _isSearching = false;

  // void _onSearchChanged(String query) {
  //   setState(() {
  //     _isSearching = query.isNotEmpty;
  //   });
  //   if (query.isNotEmpty) {
  //     getSearchMemeberRx.getMemberSearch(searchQuery: query);
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: SingleChildScrollView(
        child: Column(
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
            CustomFormField(
              hintText: "Adding member",
              //    onChanged: _onSearchChanged,
              controller: _searchController,
            ),
            UIHelper.verticalSpace(20.h),

            // ✅ DYNAMIC MEMBER LIST
            // _isSearching
            //     ? StreamBuilder(
            //       stream: getSearchMemeberRx.getTripDetailsStream,
            //       builder: (context, snapShot) {
            //         if (snapShot.connectionState == ConnectionState.waiting) {
            //           return CircularProgressIndicator();
            //         } else if (snapShot.hasData) {
            //           MemberSearchResponse response = snapShot.data;
            //           return Expanded(
            //             child: ListView.builder(
            //               padding: EdgeInsets.zero,
            //               itemCount: response.data?.length,
            //               itemBuilder: (context, index) {
            //                 final data = response.data?[index];
            //                 return InkWell(
            //                   splashColor: Colors.transparent,
            //                   highlightColor: Colors.transparent,
            //                   onTap: () {
            //                     addPersonRx
            //                         .addMember(userId: data?.id ?? "")
            //                         .waitingForSucess()
            //                         .then((success) {
            //                           if (success) {
            //                             ToastUtil.showSuccessMessage(
            //                               "Member added Successfully",
            //                             );
            //                             getMembersRx.getMembers();
            //                           }
            //                         });
            //                   },
            //                   child: Container(
            //                     padding: EdgeInsets.all(16.sp),
            //                     decoration: BoxDecoration(
            //                       color: AppColor.cF0F9FF,
            //                       borderRadius: BorderRadius.circular(12.r),
            //                     ),
            //                     child: Row(
            //                       spacing: 12.w,
            //                       children: [
            //                         CustomNetworkImage(
            //                           urls: data?.avatar ?? "",
            //                           height: 48.h,
            //                           width: 48.w,
            //                           borderRadius: 100.r,
            //                         ),
            //                         Text(
            //                           data?.fullName ?? "",
            //                           style: TextFontStyle
            //                               .headline14w400c6C757DsfPro
            //                               .copyWith(color: AppColor.c000000),
            //                         ),
            //                       ],
            //                     ),
            //                   ),
            //                 );
            //               },
            //             ),
            //           );
            //         } else {
            //           return SizedBox.shrink();
            //         }
            //       },
            //     )
            //     : StreamBuilder(
            //       stream: getMembersRx.getMembersStream,
            //       builder: (context, snapShot) {
            //         if (snapShot.connectionState == ConnectionState.waiting) {
            //           return Center(child: CircularProgressIndicator());
            //         } else if (snapShot.hasData) {
            //           MembersResponse response = snapShot.data;
            //           return ListView.builder(
            //             shrinkWrap: true,
            //             physics: NeverScrollableScrollPhysics(),
            //             itemCount: response.data?.length,
            //             itemBuilder: (context, index) {
            //               final data = response.data?[index];
            //               return Padding(
            //                 padding: EdgeInsets.only(bottom: 12.h),
            //                 child: Container(
            //                   padding: EdgeInsets.all(17.sp),
            //                   decoration: BoxDecoration(
            //                     borderRadius: BorderRadius.circular(12.r),
            //                     color: AppColor.cFFFFFF,
            //                     border: Border.all(color: AppColor.cE2E5F0),
            //                   ),
            //                   child: Row(
            //                     mainAxisAlignment:
            //                         MainAxisAlignment.spaceBetween,
            //                     children: [
            //                       Expanded(
            //                         child: Text(
            //                           data?.fullName ?? "",
            //                           style: TextFontStyle
            //                               .headline16w400c52595FsfPro
            //                               .copyWith(color: AppColor.c6C757D),
            //                         ),
            //                       ),
            //                       GestureDetector(
            //                         onTap: () {
            //                           deleteMembersRx
            //                               .deleteMembers(id: data?.id ?? "")
            //                               .waitingForSucess()
            //                               .then((success) {
            //                                 if (success) {
            //                                   ToastUtil.showLongToast(
            //                                     "Remove Members",
            //                                   );
            //                                   getMembersRx.getMembers();
            //                                 }
            //                               });
            //                         },
            //                         child: Container(
            //                           padding: EdgeInsets.all(4.sp),
            //                           decoration: BoxDecoration(
            //                             color: AppColor.cDFE3E8,
            //                             shape: BoxShape.circle,
            //                           ),
            //                           child: Icon(Icons.close),
            //                         ),
            //                       ),
            //                     ],
            //                   ),
            //                 ),
            //               );
            //             },
            //           );
            //         } else {
            //           return SizedBox.shrink();
            //         }
            //       },
            //     ),

            // UIHelper.verticalSpace(12.h),
            UIHelper.verticalSpace(20.h),

            // SAVE BUTTON
            GestureDetector(
              onTap: () {
                addPersonRx
                    .addMember(name: _searchController.text)
                    .waitingForSucess()
                    .then((success) {
                      if (success) {
                        ToastUtil.showLongToast("Member Added successfully");
                        getPersonRx.getPerson();
                        NavigationService.goBack;
                      }
                    });
              },
              child: Align(
                alignment: Alignment.centerRight,
                child: Container(
                  width: 174.w,
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(
                    horizontal: 32.w,
                    vertical: 18.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.c2C3E50,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Text(
                      textAlign: TextAlign.center,
                      "Save Members",
                      style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                        color: AppColor.cFFFFFF,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
