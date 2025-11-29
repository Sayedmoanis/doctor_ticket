import 'package:doctor_ticket/Features/home/specialization/data/model/specializations_response_model.dart';
import 'package:doctor_ticket/Features/home/specialization/logic/home_cubit.dart';
import 'package:doctor_ticket/Features/home/widgets/specializations_list/speciality_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SpecialityListView extends StatefulWidget {
  final List<SpecializationsData> specializationdatalist;
  final int selectedindex;
  const SpecialityListView({
    super.key,
    required this.specializationdatalist,
    required this.selectedindex,
  });

  @override
  State<SpecialityListView> createState() => _DoctorSpecialityListViewState();
}

class _DoctorSpecialityListViewState extends State<SpecialityListView> {
  var selectedsoecializationIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.specializationdatalist.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedsoecializationIndex = index;
              });
              context.read<HomeCubit>().getDoctorsList(
                specializationId: widget.specializationdatalist[index].id,
              );
            },
            child: SpecialityListViewItem(
              itemIndex: index,
              specializationsData: widget.specializationdatalist[index],
              selectedindex: selectedsoecializationIndex,
            ),
          );
        },
      ),
    );
  }
}
