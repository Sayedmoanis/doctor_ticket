import 'package:doctor_ticket/Features/appointment/logic/appointment_cubit/appointment_cubit.dart';
import 'package:doctor_ticket/Features/appointment/logic/appointment_cubit/appointment_state.dart';
import 'package:doctor_ticket/Features/appointment/logic/appointmentcubitdesign/appointment_Design_cubit.dart';
import 'package:doctor_ticket/core/dependency_injection/dependency_injection.dart';
import 'package:doctor_ticket/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

class DateTimeWidget extends StatelessWidget {
  final int doctorId;

  const DateTimeWidget({super.key, required this.doctorId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => getit<AppointmentCubit>())],
      child: AppointmentView(doctorId: doctorId),
    );
  }
}

class AppointmentView extends StatelessWidget {
  final int doctorId;

  const AppointmentView({super.key, required this.doctorId});

  @override
  Widget build(BuildContext context) {
    final cubitDesign = context.read<AppointmentdesignCubit>();
    final cubit = context.read<AppointmentCubit>();

    final List<DateTime> days = List.generate(
      7,
      (i) => DateTime.now().add(Duration(days: i)),
    );

    return Scaffold(
      body: BlocConsumer<AppointmentCubit, AppointmentState>(
        listener: (context, state) {
          if (state is AppointmentpostSuccess) {
            Fluttertoast.showToast(
              msg: "Appointment booked successfully",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.green,
              textColor: Colors.white,
              fontSize: 16.0,
            );
          }
          if (state is AppointmentpostError) {
            Fluttertoast.showToast(
              msg: state.message,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              fontSize: 16.0,
            );
          }
        },
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // ---------------------- التاريخ -------------------------
              Text("Select Date", style: TextStyles.font18darkBlueBold),
              const SizedBox(height: 16),
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: days.length,
                  itemBuilder: (context, index) {
                    final day = days[index];
                    final isSelected =
                        cubitDesign.state.selectedDate != null &&
                        DateFormat(
                              'yyyy-MM-dd',
                            ).format(cubitDesign.state.selectedDate!) ==
                            DateFormat('yyyy-MM-dd').format(day);
                    return GestureDetector(
                      onTap: () => cubitDesign.selectDate(day),
                      child: Container(
                        width: 70,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.blue : Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          DateFormat('E\ndd').format(day),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // ---------------------- الوقت -------------------------
              Text("Select Time", style: TextStyles.font18darkBlueBold),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                    initialEntryMode: TimePickerEntryMode.dial,

                    // 👇 إضافة الثيم ليصبح مشابه للصورة تماما
                    builder: (context, child) {
                      return Theme(
                        data: Theme.of(context).copyWith(
                          timePickerTheme: TimePickerThemeData(
                            backgroundColor: Colors.white,

                            // شكل العقرب
                            dialHandColor: Colors.blue,
                            dialBackgroundColor: Colors.blue.withOpacity(0.15),

                            // الوقت المكتوب بالأعلى
                            hourMinuteColor: Colors.white,
                            hourMinuteTextColor: Colors.black,

                            // زر AM / PM
                            dayPeriodColor: Colors.blue.withOpacity(0.2),
                            dayPeriodTextColor: Colors.black,
                            dayPeriodShape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),

                            // أيقونة تغيير الوضع (ليست مهمة)
                            entryModeIconColor: Colors.blue,
                          ),
                        ),
                        child: child!,
                      );
                    },
                  );

                  if (picked != null) {
                    final now = DateTime.now();
                    final selected = DateTime(
                      now.year,
                      now.month,
                      now.day,
                      picked.hour,
                      picked.minute,
                    );

                    // حفظ الوقت المختار في Cubit
                    cubitDesign.selectTime(
                      DateFormat('hh:mm a').format(selected),
                    );
                  }
                },

                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 18,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue, width: 1.4),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time, color: Colors.blue),
                      const SizedBox(width: 12),
                      Text(
                        cubitDesign.state.selectedTime ?? "Choose time",
                        style: const TextStyle(fontSize: 15),
                      ),
                      const Spacer(),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // ---------------------- نوع الموعد -------------------------
              Text("Appointment Type", style: TextStyles.font18darkBlueBold),
              RadioListTile(
                value: 0,
                activeColor: Colors.blue,
                groupValue: cubitDesign.state.appointmentType,
                title: Row(
                  children: const [
                    Icon(Icons.person, color: Colors.blue),
                    SizedBox(width: 8),
                    Text("In Person"),
                  ],
                ),
                onChanged: (v) => cubitDesign.selectType(v!),
              ),
              RadioListTile(
                value: 1,
                activeColor: Colors.blue,
                groupValue: cubitDesign.state.appointmentType,
                title: Row(
                  children: const [
                    Icon(Icons.videocam, color: Colors.blue),
                    SizedBox(width: 8),
                    Text("Video Call"),
                  ],
                ),
                onChanged: (v) => cubitDesign.selectType(v!),
              ),
              RadioListTile(
                value: 2,
                activeColor: Colors.blue,
                groupValue: cubitDesign.state.appointmentType,
                title: Row(
                  children: const [
                    Icon(Icons.phone, color: Colors.blue),
                    SizedBox(width: 8),
                    Text("Phone Call"),
                  ],
                ),
                onChanged: (v) => cubitDesign.selectType(v!),
              ),

              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  // شرط عدم إدخال التاريخ أو الوقت
                  if (cubitDesign.state.selectedDate == null ||
                      cubitDesign.state.selectedTime == null) {
                    Fluttertoast.showToast(
                      msg: "Please select date and time",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                      fontSize: 16.0,
                    );
                    return; // ← مهم جداً علشان يمنع الانتقال
                  }

                  final dateTime = cubitDesign.formattedStartTime;

                  if (dateTime == null) {
                    Fluttertoast.showToast(
                      msg: "Error formatting date/time",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                      fontSize: 16.0,
                    );
                    return;
                  }

                  // هنا كله تمام → ننتقل للخطوة اللي بعدها
                  cubitDesign.nextStep();

                  // إرسال البيانات للباك إند
                  cubit.makeAppointment(
                    doctorId: doctorId,
                    startTime: dateTime,
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text(
                  "Confirm Appointment",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
