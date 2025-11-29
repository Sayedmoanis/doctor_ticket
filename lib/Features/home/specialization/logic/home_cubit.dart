import 'dart:developer';

import 'package:doctor_ticket/Features/home/specialization/data/model/specializations_response_model.dart';
import 'package:doctor_ticket/Features/home/specialization/data/repo/homel_repo.dart';
import 'package:doctor_ticket/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/shared_pref_helper.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;
  HomeCubit(this._homeRepo) : super(const HomeState.initial());

  List<SpecializationsData>? specializationdatalist = [];

  void getSpecializations() async {
    emit(const HomeState.specializationsLoading());
    final response = await _homeRepo.getSpecialization();
    log(SharedPrefHelper.getString('userToken').toString());
    response.when(
      success: (specializationsResponseModel) {
        specializationdatalist =
            specializationsResponseModel.specializationDataList;

        getDoctorsList(specializationId: specializationdatalist?.first.id);
        emit(HomeState.specializationsSuccess(specializationsResponseModel));
      },
      failure: (errorHandler) {
        emit(HomeState.specializationsError(errorHandler));
      },
    );
  }

  void getDoctorsList({required int? specializationId}) {
    List<Doctors?>? specializationdoctorslist =
        getDoctorsListBySpecializationId(specializationId);
    if (specializationdoctorslist != null &&
        specializationdoctorslist.isNotEmpty) {
      emit(HomeState.doctorsSuccess(specializationdoctorslist));
    } else {
      emit(const HomeState.doctorsError());
    }
  }

  getDoctorsListBySpecializationId(specializationId) {
    return specializationdatalist
        ?.firstWhere((specialization) => specialization.id == specializationId)
        .doctorsList;
  }
}
