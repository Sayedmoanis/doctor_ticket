import 'package:doctor_ticket/Features/appointment/ui/allAppointment_screen.dart';
import 'package:doctor_ticket/Features/city/ui/city_screen.dart';
import 'package:doctor_ticket/Features/home/ui/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bottom_navigation_state.dart';

class BottomNavigationCubit extends Cubit<BottomNavigationState> {
  BottomNavigationCubit() : super(BottomNavInitial());

  int currentIndex = 0;
  List<Widget> screen = [
    const HomeScreen(),
    const CityScreen(),
    const AllappointmentScreen(),
  ];
  void changeBottomState(int index) {
    currentIndex = index;
    emit(BottomNavSuccess());
  }
}
