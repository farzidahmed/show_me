import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/auth/wallet_list/presentation/widget/custom_wallet_item_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletListScreen extends StatefulWidget {
  const WalletListScreen({super.key});

  @override
  State<WalletListScreen> createState() => _WalletListScreenState();
}

class _WalletListScreenState extends State<WalletListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          "Travel Wallet",
          style: TextFontStyle.headline24w600cA0A4B8sfPro.copyWith(
            color: AppColor.c2C3E50,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            CustomFormField(
              hintText: "Search documents",
              prefixIcon: Icon(Icons.search, size: 20.w),
            ),
            UIHelper.verticalSpace(16.h),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 2,
              itemBuilder: (context, index) {
                return CustomWalletItemWidget(
                  title: "Schengen Visa",
                  number: "123456789",
                  country: "United States",
                  expiryDate: "May 15, 2028",
                  iconPath: Assets.icons.passIcon,
                  onTap: () {},
                  onEdit: () {
                    NavigationService.goBack;
                  },
                  onDelete: () {
                    print("Delete pressed");
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
