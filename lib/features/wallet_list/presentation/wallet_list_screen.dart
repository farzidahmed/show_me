import 'dart:developer';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/wallet_list/model/person_docs_response.dart';
import 'package:claradonaldson_app/features/wallet_list/model/person_response_wallet.dart';
import 'package:claradonaldson_app/features/wallet_list/model/search_documents_response.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_add_documents_contianer_widget.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_seleted_person_widget.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_wallet_item_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
    // getdocumentsRx.getDocuments();
    getPersonRx.getPerson();
    // getdocumentsPersonRx.getDocuments(
    //   id: selectedPersonId ?? 0,
    // ); // Normal list load
  }

  int? selectedPersonId;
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

  int selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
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
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        showMember(context: context);
                      },
                      child: Padding(
                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                        padding: EdgeInsets.only(right: 16.w),
                        child: Container(
                          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                          padding: EdgeInsets.all(14.sp),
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
                    Expanded(
                      child: StreamBuilder(
                        stream: getPersonRx.getTripDetailsStream,
                        builder: (context, snapShot) {
                          if (snapShot.connectionState ==
                              ConnectionState.waiting) {
                            return SizedBox.shrink();
                          } else if (snapShot.hasData) {
                            PersonResponseWallet response = snapShot.data;
                            return SizedBox(
                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                              height: 50.h,
                              child: ListView.builder(
                                physics: BouncingScrollPhysics(),
                                //   shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemCount: response.data?.length,
                                itemBuilder: (context, index) {
                                  final bool isSelected =
                                      selectedIndex == index;
                                  final data = response.data?[index];
                                  return Padding(
                                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                    padding: EdgeInsets.only(right: 16.w),
                                    child: CustomSeletedPersonWidget(
                                      title: data?.name ?? "",
                                      bg:
                                          isSelected
                                              ? AppColor.c2C3E50
                                              : AppColor.cFFFFFF,
                                      borderColor:
                                          isSelected
                                              ? Colors.transparent
                                              : AppColor.cE2E5F0,
                                      textStyleColor:
                                          isSelected
                                              ? AppColor.cFFFFFF
                                              : AppColor.c1A1A1A,
                                      charecter: data?.firstWord ?? "",
                                      onTap: () {
                                        setState(() {
                                          selectedIndex = index;
                                          selectedPersonId = data?.id ?? 0;
                                        });
                                        getdocumentsPersonRx.getDocuments(
                                          id: data?.id ?? 0,
                                        );
                                      },
                                      onLongPress: () {
                                        showMemberDialog(
                                          context: context,
                                          titile:
                                              'Are you sure you want to remove this member from the wallet?',
                                          subTitile: '',
                                          confirmButtonName: '',
                                          cancleButtonName: 'Cancel',
                                          img: '',
                                          noTap: () {
                                            NavigationService.goBack;
                                          },
                                          yesTap: () {
                                            // deleteMembersRx
                                            //     .deleteMembers(
                                            //       id: data?.id.toString() ?? "",
                                            //     )
                                            //     .waitingForSucess()
                                            //     .then((success) {
                                            //       if (success) {
                                            //         NavigationService.goBack;
                                            //         ToastUtil.showLongToast(
                                            //           "Remove Members",
                                            //         );
                                            //         getMembersRx.getMembers();
                                            //       }
                                            //     });
                                          },
                                        );
                                      },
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
                    ),
                  ],
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                _buidSearchFiledMethod(),
                UIHelper.verticalSpaceMedium,

                // ✅ SEARCH LIST OR NORMAL LIST
                _isSearching ? _searchList() : _allDocumentsList(),
                //  UIHelper.verticalSpaceMedium,

                // ✅ ADD DOCUMENT BUTTON

                // ✅ ADD DOCUMENT BUTTON - Auto creates "My Documents" if none selected
                StreamBuilder(
                  stream: getPersonRx.getTripDetailsStream,
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      PersonResponseWallet response = snapshot.data;
                      final bool isMemberSelected = selectedPersonId != null;

                      return GestureDetector(
                        onTap: () async {
                          if (!isMemberSelected) {
                            final dataList = response.data ?? [];
                            int foundIndex = -1;
                            for (int i = 0; i < dataList.length; i++) {
                              if (dataList[i].name?.trim().toLowerCase() ==
                                  "my documents") {
                                foundIndex = i;
                                break;
                              }
                            }

                            if (foundIndex != -1) {
                              setState(() {
                                selectedIndex = foundIndex;
                                selectedPersonId = dataList[foundIndex].id ?? 0;
                              });
                              getdocumentsPersonRx.getDocuments(
                                id: selectedPersonId ?? 0,
                              );
                              showAddDocuments(
                                context: context,
                                id: selectedPersonId!,
                              );
                            } else {
                              showLoadingDialog(context);
                              bool success = await addPersonRx.addMember(
                                name: "My Documents",
                              );
                              if (success) {
                                await getPersonRx.getPerson();
                                if (mounted) {
                                  Navigator.pop(
                                    context,
                                  ); // Close loading dialog
                                }
                                final updatedData =
                                    getPersonRx.dataFetcher.value.data ?? [];
                                if (updatedData.isNotEmpty) {
                                  int newIndex = updatedData.length - 1;
                                  for (int i = 0; i < updatedData.length; i++) {
                                    if (updatedData[i].name
                                            ?.trim()
                                            .toLowerCase() ==
                                        "my documents") {
                                      newIndex = i;
                                    }
                                  }
                                  setState(() {
                                    selectedIndex = newIndex;
                                    selectedPersonId =
                                        updatedData[newIndex].id ?? 0;
                                  });
                                  getdocumentsPersonRx.getDocuments(
                                    id: selectedPersonId ?? 0,
                                  );
                                  if (mounted) {
                                    showAddDocuments(
                                      context: context,
                                      id: selectedPersonId!,
                                    );
                                  }
                                }
                              } else {
                                if (mounted) {
                                  Navigator.pop(
                                    context,
                                  ); // Close loading dialog on fail
                                }
                              }
                            }
                          } else {
                            showAddDocuments(
                              context: context,
                              id: selectedPersonId!,
                            );
                          }
                        },
                        child: AbsorbPointer(
                          child: CustomAddDocumentsContainerWidget(
                            id: selectedPersonId ?? 0,
                          ),
                        ),
                      );
                    } else {
                      return const SizedBox.shrink(); // hide button if no data yet
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buidSearchFiledMethod() {
    return CustomFormField(
      fillColor: AppColor.cFFFFFF,
      controller: _searchController,
      hintText: "Search documents",
      prefixIcon: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SvgPicture.asset(Assets.icons.searchIcon, width: 20.w),
      ),
      onChanged: _onSearchChanged,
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
                number: data?.number == null ? "" : "#${data?.number}",
                country: data?.location ?? "",
                expiryDate: data?.expiryDate ?? "",
                iconPath: Assets.icons.passIcon,
                onTap: () {
                  final fileUrl = data?.file?.toString() ?? "";
                  if (fileUrl.isEmpty) {
                    ToastUtil.showLongToast(
                      "No file uploaded for this document",
                    );
                    return;
                  }
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder:
                  //         (_) => DocumentViewerScreen(
                  //           fileUrl: fileUrl,
                  //           title: data?.title ?? "Document",
                  //         ),
                  //   ),
                  // );
                },
                onEdit: () {
                  showEditDocumentes(
                    context: context,
                    id: data?.id ?? 0,
                    onSuccess: () {
                      _onSearchChanged(_searchController.text);
                      if (selectedPersonId != null) {
                        getdocumentsPersonRx.getDocuments(
                          id: selectedPersonId!,
                        );
                      }
                    },
                  );
                },
                onDelete: () {
                  showRemoveMemberConfirmDialog(
                    context: context,
                    memberName:
                        "Are you sure you want to delete ${data?.title ?? ""}?",
                    onConfirm: () {
                      deletedDocumentsRx
                          .deleteDocuments(id: data?.id ?? 0)
                          .waitingForSucess()
                          .then((success) {
                            if (success) {
                              ToastUtil.showLongToast("Deleted Documents");
                              getdocumentsRx.getDocuments(id: data?.id ?? 0);
                              _onSearchChanged(_searchController.text);
                            }
                          });
                    },
                  );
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
    if (selectedPersonId == null) {
      return const SizedBox.shrink();
    }

    return StreamBuilder(
      stream: getdocumentsPersonRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return const SizedBox.shrink();
        } else if (snapShot.hasData) {
          PersonDocsResponse response = snapShot.data;

          // if (response.data == null || response.data!.isEmpty) {
          //   return Padding(
          //     padding: EdgeInsets.symmetric(vertical: 40.h),
          //     child: Text(
          //       "No documents found",
          //       style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
          //         color: AppColor.c6C757D,
          //       ),
          //     ),
          //   );
          // }

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: response.data?.length,
            itemBuilder: (context, index) {
              final data = response.data?[index];
              return CustomWalletItemWidget(
                title: data?.title ?? "",
                number: data?.number == null ? "" : "${data?.number}",
                country: data?.location ?? "",
                expiryDate: data?.expiryDate ?? "",
                iconPath: data?.icon ?? "",
                onTap: () {
                  final fileUrl = data?.file?.toString() ?? "";
                  if (fileUrl.isEmpty) {
                    ToastUtil.showLongToast(
                      "No file uploaded for this document",
                    );
                    return;
                  }
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (_) => DocumentViewerScreen(
                  //       fileUrl: fileUrl,
                  //       title: data?.title ?? "Document",
                  //     ),
                  //   ),
                  // );
                },
                onEdit: () {
                  showEditDocumentes(
                    context: context,
                    id: data?.id ?? 0,
                    onSuccess: () {
                      getdocumentsPersonRx.getDocuments(
                        id: selectedPersonId ?? 0,
                      );
                      if (_searchController.text.isNotEmpty) {
                        _onSearchChanged(_searchController.text);
                      }
                    },
                  );
                },
                onDelete: () {
                  // deletedDocumentsRx
                  //     .deleteDocuments(id: data?.id ?? 0)
                  //     .waitingForSucess()
                  //     .then((success) {
                  //       if (success) {
                  //         ToastUtil.showLongToast("Deleted Documents");
                  //         getdocumentsPersonRx.getDocuments(
                  //           id: selectedPersonId ?? 0,
                  //         );
                  //         _onSearchChanged(_searchController.text);
                  //       }
                  //     });
                  showRemoveMemberConfirmDialog(
                    context: context,
                    memberName:
                        "Are you sure you want to delete ${data?.title ?? ""}?",
                    onConfirm: () {
                      deletedDocumentsRx
                          .deleteDocuments(id: data?.id ?? 0)
                          .waitingForSucess()
                          .then((success) {
                            if (success) {
                              ToastUtil.showLongToast("Deleted Documents");
                              getdocumentsRx.getDocuments(id: data?.id ?? 0);
                              _onSearchChanged(_searchController.text);
                            }
                          });
                    },
                  );
                  log("data?.id >>>> ${data?.id}");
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
