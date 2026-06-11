import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/map_view/presentation/widget/search_bar_screen.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  static const CameraPosition _dhaka = CameraPosition(
    target: LatLng(23.777176, 90.399452), // Dhaka
    zoom: 14,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => NavigationService.goBack,
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 16.w),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.horizontalSpaceMedium,
            Text("Map view", style: TextFontStyle.headline20w600c1A1A1AsfPro),
          ],
        ),
      ),
      body: Stack(
        children: [
          GoogleMap(
            mapToolbarEnabled: true,
            initialCameraPosition: _dhaka,
            mapType: MapType.normal,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: true,
          ),
          Padding(
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
            child: CustomSearchTextField(padding: EdgeInsets.zero),
          ),
        ],
      ),
    );
  }
}

// InkWell _filterCheckbox(
//   FilterPropertiesCheckboxProvider provider,
//   Function toggleSelection,
//   bool isSelected,
//   String text,
// ) {
//   return InkWell(
//     onTap: () {
//       toggleSelection();
//     },
//     child: Row(
//       //spacing: 8.w,
//       children: [
//         Checkbox(
//           checkColor: AppColors.scaffoldColor,
//           activeColor: AppColors.allPrimaryColor,
//           side: BorderSide(color: AppColors.c637381),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(4.r),
//           ),
//           value: isSelected,
//           onChanged: (value) {
//             toggleSelection();
//           },
//         ),
//         Text(text, style: TextFontStyle.headline14w400c637381Poppins),
//       ],
//     ),
//   );
// }
