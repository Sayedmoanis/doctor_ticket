import 'dart:ui';

import 'package:doctor_ticket/Features/button_navigation_bar/bussiness_logic/bottom_navigation_cubit.dart';
import 'package:doctor_ticket/Features/button_navigation_bar/bussiness_logic/bottom_navigation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ButtonNavigationbarScreen extends StatelessWidget {
  const ButtonNavigationbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BottomNavigationCubit(),
      child: BlocBuilder<BottomNavigationCubit, BottomNavigationState>(
        builder: (context, state) {
          final cubit = context.read<BottomNavigationCubit>();
          return Scaffold(
            backgroundColor: const Color.fromARGB(255, 5, 95, 230),
            body: cubit.screen[cubit.currentIndex],
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(0.2),
                          Colors.white.withOpacity(0.05),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        navItem(
                          context: context,
                          index: 0,
                          icon: Icons.home,
                          label: 'Home',
                          isSelected: cubit.currentIndex == 0,
                        ),

                        navItem(
                          context: context,
                          index: 1,
                          icon: Icons.pin_drop_outlined,
                          label: 'City',
                          isSelected: cubit.currentIndex == 1,
                        ),
                        navItem(
                          context: context,
                          index: 2,
                          icon: Icons.calendar_month,
                          label: 'appointment',
                          isSelected: cubit.currentIndex == 2,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget navItem({
    required BuildContext context,
    required int index,
    required IconData icon,
    required String label,
    required bool isSelected,
  }) {
    final cubit = context.read<BottomNavigationCubit>();
    return GestureDetector(
      onTap: () => cubit.changeBottomState(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.white : Colors.white70,
            size: 22,
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 100),
            child: isSelected
                ? Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
