import 'package:doctor_ticket/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/theming/colors.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hi, Sayed!", style: TextStyles.font18darkBlueBold),
            Text("How Are you Today?", style: TextStyles.font12grayRegular),
          ],
        ),
        const Spacer(),
        CircleAvatar(
          radius: 24,
          backgroundColor: ColorManager.morelighterGray,
          child: SvgPicture.asset(
            'assets/svgs/notifications.svg',
            height: 26.h,
          ),
        ),
      ],
    );
  }
}
