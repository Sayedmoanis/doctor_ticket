import 'package:flutter/material.dart';

import '../../../core/theming/styles.dart';

class DoctorSpecialitySeeAll extends StatelessWidget {
  const DoctorSpecialitySeeAll({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Doctor Speciality', style: TextStyles.font18darkBlueBold),
        Spacer(),
        Text('See All', style: TextStyles.font12BlueRegular),
      ],
    );
  }
}
