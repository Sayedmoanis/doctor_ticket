import 'package:doctor_ticket/Features/appointment/ui/appointment_screen.dart';
import 'package:doctor_ticket/Features/doctors/logic/doctor_cubit.dart';
import 'package:doctor_ticket/Features/doctors/logic/doctor_state.dart';
import 'package:doctor_ticket/Features/doctors/ui/widgets/about_section_widget.dart';
import 'package:doctor_ticket/Features/doctors/ui/widgets/doctor_tabbar_widget.dart';
import 'package:doctor_ticket/Features/doctors/ui/widgets/location_section_widget.dart';
import 'package:doctor_ticket/Features/doctors/ui/widgets/reviews_section_widget.dart';
import 'package:doctor_ticket/core/dependency_injection/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorDetailsScreen extends StatelessWidget {
  final int doctorId;

  const DoctorDetailsScreen({super.key, required this.doctorId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getit<DoctorCubit>()..fetchDoctorDetails(doctorId),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          title: BlocBuilder<DoctorCubit, DoctorState>(
            builder: (context, state) {
              if (state is DoctorLoading) {
                return const Text("Loading...");
              } else if (state is DoctorSingleSuccess) {
                return Text(
                  state.doctor.data?.name ?? 'Unknown',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                );
              } else {
                return const Text("Doctor Details");
              }
            },
          ),
        ),
        body: BlocBuilder<DoctorCubit, DoctorState>(
          builder: (context, state) {
            if (state is DoctorLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is DoctorError) {
              return Center(child: Text(state.message));
            }

            if (state is DoctorSingleSuccess) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundImage: state.doctor.data?.photo != null
                              ? NetworkImage(state.doctor.data!.photo!)
                              : null,
                          child: (state.doctor.data?.photo != null)
                              ? const Icon(Icons.person, size: 40)
                              : null,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                state.doctor.data?.name ?? 'Unknown',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "${state.doctor.data?.degree ?? ''} | ${state.doctor.data?.specialization?.name ?? ''}",
                                style: TextStyle(color: Colors.grey[700]),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: DefaultTabController(
                      length: 3,
                      child: Column(
                        children: [
                          const DoctorTabBarWidget(), // TabBar
                          Expanded(
                            child: TabBarView(
                              // TabBarView مرتبط بالـ TabBar
                              children: [
                                AboutSectionWidget(doctor: state.doctor),
                                LocationSectionWidget(doctor: state.doctor),
                                const ReviewsSectionWidget(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AppointmentScreen(
                                doctorId: state.doctor.data?.id ?? 0,
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          "Make An Appointment",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
