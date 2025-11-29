import 'package:doctor_ticket/Features/doctors/logic/doctor_cubit.dart';
import 'package:doctor_ticket/Features/doctors/logic/doctor_state.dart';
import 'package:doctor_ticket/Features/doctors/ui/doctor_details.dart';
import 'package:doctor_ticket/core/dependency_injection/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class DoctorsListScreen extends StatelessWidget {
  final int cityId;

  const DoctorsListScreen({super.key, required this.cityId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getit<DoctorCubit>()..fetchDoctorsByCity(cityId),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Doctors',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          backgroundColor: Colors.white,
        ),
        body: BlocBuilder<DoctorCubit, DoctorState>(
          builder: (context, state) {
            if (state is DoctorLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is DoctorError) {
              return Center(child: Text(state.message));
            }
            if (state is DoctorSuccess) {
              final doctors = state.doctorResponse.data ?? [];

              if (doctors.isEmpty) {
                return const Center(child: Text('No doctors found'));
              }

              return ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: doctors.length,
                itemBuilder: (context, index) {
                  final doctor = doctors[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    child: ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DoctorDetailsScreen(doctorId: doctor.id ?? 0),
                          ),
                        );
                      },
                      leading: CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.grey[200],
                        child: ClipOval(
                          child: SvgPicture.asset(
                            'assets/svgs/ManDoctor.svg',
                            fit: BoxFit.cover,
                            width: 50,
                            height: 50,
                          ),
                        ),
                      ),

                      title: Text(
                        doctor.name ?? 'Unknown',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 2),
                          Text(
                            doctor.email ?? '',
                            style: const TextStyle(fontSize: 13),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            doctor.address ?? '',
                            style: const TextStyle(fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
