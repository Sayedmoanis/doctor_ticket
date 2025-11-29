import 'package:doctor_ticket/Features/appointment/ui/allAppointment_screen.dart';
import 'package:doctor_ticket/Features/button_navigation_bar/view/button_navigation_bar_screen.dart';
import 'package:doctor_ticket/Features/home/ui/home_screen.dart';
import 'package:doctor_ticket/Features/login/ui/login_screen.dart';
import 'package:doctor_ticket/Features/onboarding/onboarding_screen.dart';
import 'package:doctor_ticket/Features/sign_up/ui/sign_up_screen.dart';
import 'package:doctor_ticket/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Features/button_navigation_bar/bussiness_logic/bottom_navigation_cubit.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboardingScreen:
        return MaterialPageRoute(builder: (_) => OnboardingScreen());

      case Routes.loginScreen:
        return MaterialPageRoute(builder: (_) => LoginScreen());

      case Routes.appointmentScreen:
        return MaterialPageRoute(builder: (_) => AllappointmentScreen());

      case Routes.buttonNavigationbarScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => BottomNavigationCubit(),
            child: ButtonNavigationbarScreen(),
          ),
        );

      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());

      case Routes.signUpScreen:
        return MaterialPageRoute(builder: (_) => SignupScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              Scaffold(body: Text('no route found for ${settings.name}')),
        );
    }
  }
}
