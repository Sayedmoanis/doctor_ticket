import 'package:doctor_ticket/Features/doctors/data/model/doctor_model_details.dart';
import 'package:flutter/material.dart';

class LocationSectionWidget extends StatelessWidget {
  final DoctorResponseSingle doctor;

  const LocationSectionWidget({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    final city = doctor.data!.city?.name ?? '';
    final governrate = doctor.data!.city?.governrate?.name ?? '';
    final address = doctor.data!.address ?? '';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          title("Practice Place"),
          content("$city, $governrate"),
          space(),

          title("Full Address"),
          content(address),
          const SizedBox(height: 20),

          title("Location Map"),
          const SizedBox(height: 10),

          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Icon(Icons.location_pin, size: 50, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Widget title(String t) => Text(
    t,
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  );

  Widget content(String t) =>
      Text(t, style: const TextStyle(fontSize: 14, color: Colors.black87));

  Widget space() => const SizedBox(height: 16);
}
