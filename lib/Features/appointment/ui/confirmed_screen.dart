import 'package:doctor_ticket/Features/appointment/logic/appointmentcubitdesign/appointment_Design_cubit.dart';
import 'package:doctor_ticket/Features/button_navigation_bar/view/button_navigation_bar_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConfirmedScreen extends StatelessWidget {
  final int doctorId;

  const ConfirmedScreen({super.key, required this.doctorId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<AppointmentdesignCubit, AppointmentdesignState>(
        builder: (context, state) {
          return Column(
            children: [
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.check_circle, color: Colors.green, size: 80),
                    SizedBox(height: 16),
                    Text(
                      "Booking Confirmed",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),

              // المحتوى الأصلي
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const Text("Summary", style: TextStyle(fontSize: 20)),

                    summaryItem("Doctor ID", "$doctorId"),
                    summaryItem(
                      "Time",
                      state.selectedTime ?? "No time selected",
                    ),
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
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                      ),
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ButtonNavigationbarScreen(),
                          ),
                          (route) => false,
                        );
                      },

                      child: const Text(
                        "Done",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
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
