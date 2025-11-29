import 'package:flutter/material.dart';

class DoctorTabBarWidget extends StatelessWidget {
  const DoctorTabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabBar(
      indicatorColor: Colors.blue,
      labelColor: Colors.blue,
      unselectedLabelColor: Colors.grey,
      tabs: [
        Tab(text: "About"),
        Tab(text: "Location"),
        Tab(text: "Reviews"),
      ],
    );
  }
}
