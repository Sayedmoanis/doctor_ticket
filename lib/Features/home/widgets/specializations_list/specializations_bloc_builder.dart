import 'package:doctor_ticket/Features/home/specialization/logic/home_cubit.dart';
import 'package:doctor_ticket/Features/home/specialization/logic/home_state.dart';
import 'package:doctor_ticket/Features/home/widgets/doctor_list/doctors_shimmer_loading.dart';
import 'package:doctor_ticket/Features/home/widgets/specializations_list/SpecialityListview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SpecializationsBlocBuilder extends StatelessWidget {
  const SpecializationsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          current is SpecializationsSuccess ||
          current is SpecializationsError ||
          current is SpecializationsLoading,

      builder: (context, state) {
        return state.maybeWhen(
          specializationsLoading: () {
            return setupLoading();
          },

          specializationsSuccess: (specializationsResponseModel) {
            var specializationList =
                specializationsResponseModel.specializationDataList;
            return setupSuccess(specializationList);
          },

          specializationsError: (errorHandler) => setupError(),
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }

  Widget setupLoading() {
    return Expanded(child: Column(children: [DoctorsShimmerLoading()]));
  }

  Widget setupSuccess(specializationsList) {
    return SpecialityListView(
      specializationdatalist: specializationsList,
      selectedindex: 0,
    );
  }

  Widget setupError() {
    return const SizedBox.shrink();
  }
}
