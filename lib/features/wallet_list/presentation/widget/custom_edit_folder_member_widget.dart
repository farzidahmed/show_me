import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomEditFolderMemberWidget extends StatefulWidget {
  final String initialName;
  final int memberId;

  const CustomEditFolderMemberWidget({
    super.key,
    required this.initialName,
    required this.memberId,
  });

  @override
  State<CustomEditFolderMemberWidget> createState() =>
      _CustomEditFolderMemberWidgetState();
}

class _CustomEditFolderMemberWidgetState
    extends State<CustomEditFolderMemberWidget> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialName);
  }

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

            UIHelper.verticalSpaceMedium,
            Text(
              "Name",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpaceSmall,
            CustomFormField(
              hintText: "Edit member name",
              controller: _searchController,
            ),
            UIHelper.verticalSpaceMedium,

            CustomAddButtonWIdget(
              onTap: () {
                if (_searchController.text.trim().isEmpty) {
                  ToastUtil.showLongToast("Please enter a member name");
                  return;
                }

                editPersonRx
                    .editMember(
                      id: widget.memberId,
                      name: _searchController.text.trim(),
                    )
                    .waitingForSucess()
                    .then((success) {
                      if (success) {
                        ToastUtil.showLongToast("Member updated successfully");
                        getPersonRx.getPerson();
                        NavigationService.goBack;
                      }
                    });
              },
              buttonName: "Save Member",
            ),
          ],
        ),
      ),
    );
  }
}
