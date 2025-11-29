import 'package:doctor_ticket/Features/appointment/logic/appointment_cubit/appointment_cubit.dart';
import 'package:doctor_ticket/Features/appointment/logic/appointment_cubit/appointment_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';

class AllappointmentScreen extends StatelessWidget {
  const AllappointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GetIt.instance<AppointmentCubit>()..getAppointments(),
      child: BlocBuilder<AppointmentCubit, AppointmentState>(
        builder: (context, state) {
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: _buildBody(state),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(AppointmentState state) {
    if (state is AppointmentgetLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is AppointmentgetError) {
      return Center(
        child: Text(
          state.message,
          style: const TextStyle(fontSize: 16, color: Colors.red),
        ),
      );
    }

    if (state is AppointmentgetSuccess) {
      final appointments = state.appointmentgetModel.data;

      return ListView(
        children: [
          const Text(
            'All Appointments',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Here you can see all your booked appointments.',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 24),

          if (appointments.isEmpty)
            const Center(
              child: Text(
                "No Appointments Found",
                style: TextStyle(fontSize: 18),
              ),
            )
          else
            ...appointments.map((item) => _appointmentCard(item)),
        ],
      );
    }

    return const SizedBox();
  }

  /// ---------------- Helper to check if date expired ----------------

  DateTime parseAppointmentDate(String date) {
    try {
      // شكل التاريخ اللي راجع من API
      final format = DateFormat("EEEE, MMMM d, yyyy h:mm a", "en_US");
      return format.parse(date);
    } catch (e) {
      print("Date Parse Error: $e");
      rethrow;
    }
  }

  bool isExpired(String startTime) {
    final date = parseAppointmentDate(startTime);
    return date.isBefore(DateTime.now());
  }

  /// ---------------- Appointment Card ----------------

  Widget _appointmentCard(dynamic item) {
    final doctor = item.doctor;

    // Check if the appointment is expired
    final bool expired = isExpired(item.appointmentTime);

    // Override status if expired
    final String statusText = expired ? "Expired" : item.status;
    final Color statusColor = expired
        ? Colors.red
        : (item.status == "pending" ? Colors.orange : Colors.green);

    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: SvgPicture.asset(
                    "assets/svgs/ManDoctor.svg",
                    width: 70,
                    height: 70,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctor.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        doctor.specialization.name,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            Divider(color: Colors.grey[300]),

            _rowItem("Appointment Time", item.appointmentTime),
            _rowItem("End Time", item.appointmentEndTime),
            _rowItem("Price", "${item.appointmentPrice} EGP"),
            _rowItem("Status", statusText, color: statusColor),
            _rowItem("Notes", item.notes.isEmpty ? "No notes" : item.notes),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  /// ---------------- Row Item ----------------

  Widget _rowItem(String title, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text(
            "$title:",
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 15, color: color ?? Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
