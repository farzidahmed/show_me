import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/to_do_list/presentation/widget/custom_to_list_tile_widget.dart';
import 'package:claradonaldson_app/features/travel_expense/model/get_expense_list_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ToDoListScreen extends StatefulWidget {
  const ToDoListScreen({super.key});

  @override
  State<ToDoListScreen> createState() => _ToDoListScreenState();
}

class _ToDoListScreenState extends State<ToDoListScreen> {
  @override
  void initState() {
    getExpenseRx.getExpense();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          "To-Do List",
          style: TextFontStyle.headline24w600cA0A4B8sfPro.copyWith(
            color: AppColor.c2C3E50,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.h),
        child: Column(
          children: [
            StreamBuilder(
              stream: getExpenseRx.getTripDetailsStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapShot.hasData) {
                  GetExpenseListResponse response = snapShot.data;

                  if (response.data == null || response.data!.isEmpty) {
                    return Center(
                      child:
                      // Padding(
                      //   padding: EdgeInsets.only(top: 200.h),
                      //   child: SvgPicture.asset(Assets.icons.toDoSecond),
                      // ),
                      Padding(
                        padding: EdgeInsetsGeometry.only(top: 200.r),
                        child: Center(
                          child: Column(
                            spacing: 6.h,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                Assets.images.to.path,
                                width: 64.w,
                                height: 64.h,
                              ),
                              Text(
                                "No To-Dos",
                                style: TextFontStyle.headline24w600cA0A4B8sfPro
                                    .copyWith(fontWeight: FontWeight.w500),
                              ),
                              // Text(
                              //   description,
                              //   style: TextFontStyle
                              //       .headline16w400c52595FsfPro
                              //       .copyWith(color: AppColor.cA0A4B8),
                              //   textAlign: TextAlign.center,
                              // ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 60.w),
                                child: Text(
                                  textAlign: TextAlign.center,
                                  "Create a trip to start adding your to-dos",
                                  style: TextFontStyle
                                      .headline16w400c52595FsfPro
                                      .copyWith(color: AppColor.cA0A4B8),
                                ),
                              ),
                              // CustonNoTextResponseWIdget(
                              //   title: 'No Expenses',
                              //   description:
                              //       'Create your first trip to add your expenses',
                              //   icon: Assets.icons.expensesSecond,
                              // ),
                            ],
                          ),
                        ),
                      ),
                    );
                    //  Padding(
                    //   padding: EdgeInsets.only(top: 200.h),
                    //   child: Center(
                    //     child: Column(
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       crossAxisAlignment: CrossAxisAlignment.center,
                    //       children: [
                    //         SvgPicture.asset(Assets.icons.sfd),

                    //         Text(
                    //           "No To-Do's",
                    //           style: TextFontStyle.headline24w600cA0A4B8sfPro
                    //               .copyWith(color: AppColor.c6C757D),
                    //         ),
                    //         UIHelper.verticalSpace(8.h),
                    //         Text(
                    //           "Create your first trip to add your To-Do",
                    //           style: TextFontStyle.headline16w400c52595FsfPro
                    //               .copyWith(color: AppColor.c6C757D),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    //   //  Image.asset(Assets.images.toPng.path),
                    // );
                  }
                  return Expanded(
                    child: ListView.builder(
                      physics: BouncingScrollPhysics(),
                      itemCount: response.data?.length,
                      itemBuilder: (context, index) {
                        final trip = response.data?[index];
                        String travelers =
                            trip?.members
                                ?.map((member) => member.fullName ?? "")
                                .where((name) => name.isNotEmpty)
                                .join(", ") ??
                            "No travelers";
                        return Padding(
                          padding: EdgeInsets.only(bottom: 16.h),
                          child: Dismissible(
                            key: ValueKey(response.data?[index]),
                            onDismissed: (DismissDirection direction) {
                              deleleteTripRx
                                  .deleteTrip(id: trip?.id ?? 0)
                                  .waitingForSucess()
                                  .then((success) {
                                    if (success) {
                                      ToastUtil.showLongToast("Remove Trip");
                                      getExpenseRx.getExpense();
                                    }
                                  });
                            },
                            child: CustomToDoListTileWidget(
                              tripTitle: trip?.tripName ?? "",
                              dateRange: trip?.dateRange ?? "",
                              travelers: travelers,
                              progressText: trip?.display ?? "",
                              iconPath: Assets.icons.doneIcon2,
                              isCompleted: true,
                              onTap: () {
                                NavigationService.navigateToWithArgs(
                                  Routes.addToListScreen,
                                  {
                                    'id': trip?.id ?? "",
                                    'tile': trip?.tripName ?? "",
                                  },
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
