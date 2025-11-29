import 'package:doctor_ticket/Features/home/widgets/HomeTopBar.dart';
import 'package:doctor_ticket/Features/home/widgets/doctor_list/DoctorSblocbuilder.dart';
import 'package:doctor_ticket/Features/home/widgets/specializations_list/specializations_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/dependency_injection/dependency_injection.dart';
import '../../../core/helpers/spacing.dart';
import '../specialization/logic/home_cubit.dart';
import '../widgets/DoctorBlueContainer.dart';
import '../widgets/DoctorSpecialitySeeAll.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getit<HomeCubit>()..getSpecializations(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HomeTopBar(),
                SizedBox(height: 25.h),
                const DoctorBlueContainer(),
                verticalSpace(24),
                const DoctorSpecialitySeeAll(),
                //verticalSpace(10),
                const SpecializationsBlocBuilder(),
                // verticalSpace(8),
                const DoctorSblocbuilder(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
