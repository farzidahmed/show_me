import 'dart:developer';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/auth/wallet_list/model/documents_response.dart';
import 'package:claradonaldson_app/features/auth/wallet_list/presentation/widget/custom_wallet_item_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:dotted_border/dotted_border.dart';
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
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            CustomFormField(
              hintText: "Search documents",
              prefixIcon: Icon(Icons.search, size: 20.w),
            ),
            UIHelper.verticalSpace(16.h),

            StreamBuilder(
              stream: getdocumentsRx.getTripDetailsStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapShot.hasData) {
                  DocumentsResponse response = snapShot.data;
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: response.data?.length,
                    itemBuilder: (context, index) {
                      final data = response.data?[index];
                      return CustomWalletItemWidget(
                        title: data?.title ?? "",
                        number: data?.number ?? "",
                        country: data?.location ?? "",
                        expiryDate: data?.expiryDate ?? "",
                        iconPath: Assets.icons.passIcon,
                        onTap: () {},
                        onEdit: () {
                          showEditDocumentes(context: context);
                        },
                        onDelete: () {
                          log("Delete pressed");
                        },
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
            UIHelper.verticalSpace(16.h),
            GestureDetector(
              onTap: () {
                showAddDocuments(context: context);
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14.r),
                child: DottedBorder(
                  options: RectDottedBorderOptions(
                    dashPattern: [5, 3],
                    strokeWidth: 1.5,

                    color: AppColor.cE2E5F0,
                  ),
                  child: Container(
                    padding: EdgeInsets.all(16.sp),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(15.sp),
                          decoration: BoxDecoration(
                            color: AppColor.cEEF1F5,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.add, size: 18.h),
                        ),
                        UIHelper.verticalSpace(8.h),
                        Text(
                          "Add Document",
                          style: TextFontStyle.headline16w500C9A9A9AsfPro
                              .copyWith(color: AppColor.c1A1A1A),
                        ),
                        UIHelper.verticalSpace(16.h),
                        Text(
                          "Upload passports, visas, insurance, or other travel documents",
                          style: TextFontStyle.headline14w400c3D4040sfPro
                              .copyWith(
                                fontWeight: FontWeight.w200,
                                color: AppColor.c6C757D,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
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
