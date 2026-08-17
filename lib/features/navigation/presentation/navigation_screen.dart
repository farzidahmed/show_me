import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/auth/data/rx_notification_token/api.dart';
import 'package:claradonaldson_app/features/calender/presentation/calender_screen.dart';
import 'package:claradonaldson_app/features/calender/presentation/second_calender_screen.dart';
import 'package:claradonaldson_app/features/home/presentation/home_screen.dart';
import 'package:claradonaldson_app/features/to_do_list/presentation/to_do_list_screen.dart';
import 'package:claradonaldson_app/features/travel_expense/presentation/travel_expense_screen.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/wallet_list_screen.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    SecondCalenderScreen(),
    TravelExpenseScreen(),
    ToDoListScreen(),
    WalletListScreen(),
  ];
  @override
  void initState() {
    if (appData.read(kKeyFCMToken) != null) {
      TokenApi.instance
          .token(
            deviceId: appData.read(kKeyDeviceID),
            fcm: appData.read(kKeyFCMToken),
          )
          .catchError((error) {
            debugPrint('Token ignored error: $error');
            return {};
          });
    }

    getProfileRx.getProfile();
    getExpenseRx.getExpense();
    //  getdocumentsRx.getDocuments();
    getPersonRx.getPerson();
    //  getBookingRx.getBooking(id: id)
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColor.cFFFFFF,
          border: Border.all(color: AppColor.cC4CDD5),
          // borderRadius: BorderRadius.only(
          //   topLeft: Radius.circular(20.r),
          //   topRight: Radius.circular(20.r),
          // ),
          boxShadow: [
            BoxShadow(
              color: const Color(0x142C3E50),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        height: 88.h,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            /// Animated top indicator
            AnimatedAlign(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              alignment: _getAlignment(selectedIndex),
              child: Container(
                // margin: EdgeInsets.only(top: 4.h),
                height: 2.h,
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                width: 64.w,
                decoration: BoxDecoration(
                  color: AppColor.c2C3E50,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),

            /// Navigation items
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                padding: EdgeInsets.only(bottom: 32.h, top: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(
                      0,
                      Assets.icons.homeFill4,
                      Assets.icons.homeBold3,
                      "Home",
                    ),
                    _buildNavItem(
                      1,
                      Assets.icons.calenderIconBold,
                      Assets.icons.calenderBoldIcon,

                      "Calendar",
                    ),
                    _buildNavItem(
                      2,
                      Assets.icons.expensiveFillIcon,
                      Assets.icons.expensiveBoldIcon,
                      "Expenses",
                    ),
                    _buildNavItem(
                      3,
                      Assets.icons.toDoIcon,
                      Assets.icons.toDoBoldIcon,
                      "To-Do",
                    ),
                    _buildNavItem(
                      4,
                      Assets.icons.walletFileIcon,
                      Assets.icons.walletBoldIcon,
                      "Wallet",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    String icon,
    String selectedIcon,
    String label,
  ) {
    final bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => selectedIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            isSelected ? selectedIcon : icon,
            width: 22.w,
            height: 22.h,
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextFontStyle.headline12w400c6C757DsfPro.copyWith(
              color: isSelected ? AppColor.c2C3E50 : AppColor.c89949D,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  /// Helper: calculates the alignment of the indicator based on selected index
  Alignment _getAlignment(int index) {
    switch (index) {
      case 0:
        return Alignment(-1.0, -1.0);
      case 1:
        return Alignment(-0.5, -1.0);
      case 2:
        return Alignment(0.0, -1.0);
      case 3:
        return Alignment(0.5, -1.0);
      case 4:
        return Alignment(1.0, -1.0);
      default:
        return Alignment(-1.0, -1.0);
    }
  }
}
