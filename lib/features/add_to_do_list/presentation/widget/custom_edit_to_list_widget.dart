import 'package:claradonaldson_app/features/add_to_do_list/presentation/add_to_list_screen.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomEditToListWidget extends StatelessWidget {
  const CustomEditToListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 10.h),
          child: CustomAddToDoListTileWidget(
            titile: 'Buy souvenirs in Oia',
            date: 'Jul 15, 2025',
            name: 'Saima',
            icons: Assets.icons.selectedRation,

            isIcons: true,

            onTap: () {},
          ),
        );
      },
    );
  }
}
