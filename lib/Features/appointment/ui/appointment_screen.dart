import 'package:doctor_ticket/Features/appointment/logic/appointmentcubitdesign/appointment_Design_cubit.dart';
import 'package:doctor_ticket/Features/appointment/ui/date_time_widget.dart';
import 'package:doctor_ticket/Features/appointment/ui/payment_widget.dart';
import 'package:doctor_ticket/Features/appointment/ui/summary_widget.dart';
import 'package:doctor_ticket/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentScreen extends StatelessWidget {
  final int doctorId;

  const AppointmentScreen({super.key, required this.doctorId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AppointmentdesignCubit(),
      child: BlocBuilder<AppointmentdesignCubit, AppointmentdesignState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              title: Text(
                "Book Appointment",
                style: TextStyles.font18darkBlueBold,
              ),

              elevation: 0,
            ),
            body: Column(
              children: [
                // ---------- STEP INDICATOR ----------
                _buildStepHeader(state.currentStep),

                Expanded(
                  child: IndexedStack(
                    index: state.currentStep,
                    children: [
                      DateTimeWidget(doctorId: doctorId),
                      PaymentWidget(),
                      SummaryWidget(doctorId: doctorId),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Step Header
  Widget _buildStepHeader(int step) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _stepWithLabel("1", "Date & Time", step, 0),
          _line(step, 0),
          _stepWithLabel("2", "Payment", step, 1),
          _line(step, 1),
          _stepWithLabel("3", "Summary", step, 2),
        ],
      ),
    );
  }

  // دائرة مع النص تحتها
  Widget _stepWithLabel(
    String number,
    String label,
    int currentStep,
    int stepIndex,
  ) {
    Color circleColor;
    if (currentStep > stepIndex) {
      circleColor = Colors.green; // خلصت، أخضر
    } else if (currentStep == stepIndex) {
      circleColor = Colors.blue; // المرحلة الحالية، أزرق
    } else {
      circleColor = Colors.grey[300]!; // لسه ما وصلناش ليها
    }

    return Column(
      children: [
        CircleAvatar(
          backgroundColor: circleColor,
          child: Text(number, style: const TextStyle(color: Colors.white)),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  // الخط بين الدوائر
  Widget _line(int currentStep, int lineIndex) {
    return Expanded(
      child: Container(
        height: 2,
        color: currentStep > lineIndex ? Colors.green : Colors.grey[300],
      ),
    );
  }
}
