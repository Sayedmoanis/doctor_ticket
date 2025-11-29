import 'package:doctor_ticket/Features/city/ui/widgets/city_grid_section.dart';
import 'package:doctor_ticket/Features/city/ui/widgets/topbar_section.dart';
import 'package:flutter/material.dart';

class CityScreen extends StatelessWidget {
  const CityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              TopbarSection(),
              SizedBox(height: 20),
              Expanded(child: CityGridSection()),
            ],
          ),
        ),
      ),
    );
  }
}
