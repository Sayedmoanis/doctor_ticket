import 'package:doctor_ticket/Features/appointment/logic/appointmentcubitdesign/appointment_Design_cubit.dart';
import 'package:doctor_ticket/Features/appointment/ui/confirmed_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SummaryWidget extends StatelessWidget {
  final int doctorId;

  const SummaryWidget({super.key, required this.doctorId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppointmentdesignCubit, AppointmentdesignState>(
      builder: (context, state) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text("Summary", style: TextStyle(fontSize: 20)),

            summaryItem("Doctor ID", "$doctorId"),
            summaryItem("Time", state.selectedTime ?? "No time selected"),
            summaryItem(
              "Appointment Type",
              state.appointmentType == 0
                  ? "In Person"
                  : state.appointmentType == 1
                  ? "Video Call"
                  : "Phone Call",
            ),
            summaryItem(
              "Payment Method",
              state.paymentMethod == 0
                  ? "Credit Card"
                  : state.paymentMethod == 1
                  ? "PayPal"
                  : "Bank Transfer",
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<AppointmentdesignCubit>(),
                      child: ConfirmedScreen(doctorId: doctorId),
                    ),
                  ),
                );
              },
              child: const Text(
                "Book Now",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget summaryItem(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        Text(value, style: const TextStyle(fontSize: 16)),
        const Divider(),
      ],
    );
  }
}
