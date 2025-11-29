import 'package:flutter/material.dart';

import '../../data/model/doctor_model_details.dart';

class AboutSectionWidget extends StatelessWidget {
  final DoctorResponseSingle doctor;

  const AboutSectionWidget({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    final description = doctor.data!.description ?? 'No description';
    final gender = doctor.data!.gender ?? 'Unknown';
    final specialization = doctor.data!.specialization?.name ?? 'N/A';
    final startTime = doctor.data!.startTime ?? '';
    final endTime = doctor.data!.endTime ?? '';
    final price = doctor.data!.appointPrice?.toString() ?? '0';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          title("About me"),
          content(description),
          space(),

          title("Gender"),
          content(gender),
          space(),

          title("Specialization"),
          content(specialization),
          space(),

          title("Working Time"),
          content("$startTime - $endTime"),
          space(),

          title("Appointment Price"),
          content("$price EGP"),
        ],
      ),
    );
  }

  Widget title(String t) =>
      Text(t, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold));

  Widget content(String t) =>
      Text(t, style: const TextStyle(fontSize: 14, color: Colors.black87));

  Widget space() => const SizedBox(height: 16);
}
