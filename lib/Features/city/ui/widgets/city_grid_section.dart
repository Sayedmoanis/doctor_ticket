import 'package:doctor_ticket/Features/city/logic/city_cubit.dart';
import 'package:doctor_ticket/Features/city/logic/city_state.dart';
import 'package:doctor_ticket/Features/doctors/ui/doctors_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/dependency_injection/dependency_injection.dart';

class CityGridSection extends StatelessWidget {
  const CityGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getit<CityCubit>()..getCity(),
      child: BlocBuilder<CityCubit, CityState>(
        builder: (context, state) {
          if (state is CityLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CityError) {
            return Center(child: Text(state.message));
          }

          if (state is CitySuccess) {
            final cities = state.cityResponse;

            return GridView.builder(
              padding: const EdgeInsets.only(bottom: 20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
              ),
              itemCount: cities.data!.length,
              itemBuilder: (context, index) {
                final city = cities.data![index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DoctorsListScreen(cityId: city.id!),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.location_city,
                            color: Colors.blueAccent,
                            size: 40,
                          ),
                          const SizedBox(height: 10),

                          // اسم المحافظة من ال API
                          Text(
                            city.name ?? "Governorate",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 4),

                          // اسم المدينة من ال API
                          Text(
                            city.name ?? "City",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
