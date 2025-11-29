import 'package:doctor_ticket/core/dependency_injection/dependency_injection.dart';
import 'package:doctor_ticket/core/helpers/constants.dart';
import 'package:doctor_ticket/core/helpers/shared_pref_helper.dart';
import 'package:doctor_ticket/core/routing/app_router.dart';
import 'package:doctor_ticket/doc_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show ScreenUtil;

import 'core/helpers/bloc_observer.dart';

void main() async {
  await ScreenUtil.ensureScreenSize();
  await checkIfLoading();
  Bloc.observer = MyBlocObserver();
  setupGetit();

  runApp(DocApp(appRouter: AppRouter()));
}

checkIfLoading() async {
  String? usertoken = await SharedPrefHelper.getString('userToken');
  if (usertoken!.isNotEmpty) {
    isLoggedInUser = true;
  } else {
    isLoggedInUser = false;
  }
}
