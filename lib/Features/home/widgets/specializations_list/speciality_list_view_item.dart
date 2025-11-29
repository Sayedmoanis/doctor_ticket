import 'package:doctor_ticket/Features/home/specialization/data/model/specializations_response_model.dart';
import 'package:doctor_ticket/core/helpers/spacing.dart';
import 'package:doctor_ticket/core/theming/colors.dart';
import 'package:doctor_ticket/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SpecialityListViewItem extends StatelessWidget {
  final SpecializationsData? specializationsData;
  final int itemIndex;
  final int selectedindex;
  const SpecialityListViewItem({
    super.key,
    this.specializationsData,
    required this.itemIndex,
    required this.selectedindex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(start: itemIndex == 0 ? 0 : 24.w),
      child: Column(
        children: [
          itemIndex == selectedindex
              ? Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorManager.darkBlue),
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: ColorManager.ligtblue,
                    child: SvgPicture.asset(
                      'assets/svgs/ManDoctor.svg',
                      height: 42.h,
                      width: 42.w,
                    ),
                  ),
                )
              : CircleAvatar(
                  radius: 28,
                  backgroundColor: ColorManager.ligtblue,
                  child: SvgPicture.asset(
                    'assets/svgs/ManDoctor.svg',
                    height: 48.h,
                    width: 48.w,
                  ),
                ),
          verticalSpace(8.h),
          Text(
            specializationsData?.name ?? 'specialization',
            style: itemIndex == selectedindex
                ? TextStyles.font13DarkBlueMedium
                : TextStyles.font14DarkBlueMedium,
          ),
        ],
      ),
    );
  }
}
