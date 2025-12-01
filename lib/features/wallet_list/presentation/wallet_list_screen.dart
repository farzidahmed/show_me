import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/wallet_list/model/documents_response.dart';
import 'package:claradonaldson_app/features/wallet_list/model/search_documents_response.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_wallet_item_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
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
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    getdocumentsRx.getDocuments(); // Normal list load
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _isSearching = query.isNotEmpty;
    });

    if (query.isNotEmpty) {
      getSearchDocumentsRx.searchDocuments(searchQuery: query);
    }
  }

  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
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
            SizedBox(
              height: 60.h,
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                itemCount: 3,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final bool isSelected = selectedIndex == index;

                  return Padding(
                    padding: EdgeInsets.only(right: 12.w),
                    child: Row(
                      children: [
                        if (index == 0) // ✅ Only first index will show Add icon
                          GestureDetector(
                            onTap: () {
                              showMember(context: context);
                            },
                            child: Padding(
                              padding: EdgeInsets.only(right: 12.w),
                              child: Container(
                                padding: EdgeInsets.all(15.sp),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF3C4D5E),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 28,
                                ),
                              ),
                            ),
                          ),

                        CustomSeletedPersonWidget(
                          title: 'Domini',
                          bg: isSelected ? AppColor.c2C3E50 : AppColor.cFFFFFF,
                          borderColor:
                              isSelected
                                  ? Colors.transparent
                                  : AppColor.cE2E5F0,
                          textStyleColor:
                              isSelected ? AppColor.cFFFFFF : AppColor.c1A1A1A,
                          charecter: 'D',
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            UIHelper.verticalSpace(12.h),
            CustomFormField(
              controller: _searchController,
              hintText: "Search documents",
              prefixIcon: Icon(Icons.search, size: 20.w),
              onChanged: _onSearchChanged,
            ),
            UIHelper.verticalSpace(16.h),

            // ✅ SEARCH LIST OR NORMAL LIST
            _isSearching ? _searchList() : _allDocumentsList(),

            UIHelper.verticalSpace(16.h),

            // ✅ ADD DOCUMENT BUTTON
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

  // ✅ SEARCH DOCUMENTS LIST
  Widget _searchList() {
    return StreamBuilder(
      stream: getSearchDocumentsRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapShot.hasData) {
          SearchDocumentsResponse response = snapShot.data;

          if (response.data == null || response.data!.isEmpty) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 40.h),
              child: Text(
                "No documents found",
                style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                  color: AppColor.c6C757D,
                ),
              ),
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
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
                  deletedDocumentsRx
                      .deleteDocuments(id: data?.id ?? 0)
                      .waitingForSucess()
                      .then((success) {
                        if (success) {
                          ToastUtil.showLongToast("Deleted Documents");
                          getdocumentsRx.getDocuments();
                          _onSearchChanged(_searchController.text);
                        }
                      });
                },
              );
            },
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  // ✅ NORMAL DOCUMENTS LIST
  Widget _allDocumentsList() {
    return StreamBuilder(
      stream: getdocumentsRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapShot.hasData) {
          DocumentsResponse response = snapShot.data;

          if (response.data == null || response.data!.isEmpty) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 40.h),
              child: Text(
                "No documents found",
                style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                  color: AppColor.c6C757D,
                ),
              ),
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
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
                  deletedDocumentsRx
                      .deleteDocuments(id: data?.id ?? 0)
                      .waitingForSucess()
                      .then((success) {
                        if (success) {
                          ToastUtil.showLongToast("Deleted Documents");
                          getdocumentsRx.getDocuments();
                          _onSearchChanged(_searchController.text);
                        }
                      });
                },
              );
            },
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}

class CustomSeletedPersonWidget extends StatelessWidget {
  final String title;
  final String charecter;
  final Color bg;
  final Color borderColor;
  final Color textStyleColor;
  final VoidCallback onTap;
  const CustomSeletedPersonWidget({
    super.key,
    required this.title,
    required this.bg,
    required this.borderColor,
    required this.textStyleColor,
    required this.charecter,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.sp),
        decoration: BoxDecoration(
          border: Border.all(color: borderColor),
          color: bg,
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Row(
          spacing: 12.w,
          children: [
            Container(
              padding: EdgeInsets.all(11.h),
              decoration: BoxDecoration(
                color: AppColor.c0D9488,
                shape: BoxShape.circle,
              ),
              child: Text(
                charecter,
                style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
                  color: AppColor.cFFFFFF,
                ),
              ),
            ),

            Text(
              title,
              style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
                color: textStyleColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
