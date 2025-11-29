import 'package:doctor_ticket/Features/home/specialization/data/model/specializations_response_model.dart';
import 'package:doctor_ticket/core/helpers/spacing.dart';
import 'package:doctor_ticket/core/theming/styles.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorsListViewItem extends StatelessWidget {
  final Doctors? doctorsModel;
  const DoctorsListViewItem({super.key, this.doctorsModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: Image.network(
              width: 110.w,
              height: 120.h,
              'https://www.ama.com.au/sites/default/files/inline-images/317_MG_6618%20-%20High%20Res%20crop.jpg',
              fit: BoxFit.cover,
            ),
          ),
          horizontalSpace(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctorsModel?.name ?? 'name',
                  style: TextStyles.font18darkBlueBold,
                  overflow: TextOverflow.ellipsis,
                ),
                verticalSpace(5),
                Text(
                  '${doctorsModel?.degree} | ${doctorsModel?.phone}',
                  style: TextStyles.font13GrayRegular,
                ),
                verticalSpace(5),
                Text(
                  doctorsModel?.email ?? 'address',
                  style: TextStyles.font13GrayRegular,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
