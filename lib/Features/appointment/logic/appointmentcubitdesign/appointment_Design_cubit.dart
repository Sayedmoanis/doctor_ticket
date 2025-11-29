import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

part 'appointment_Design_state.dart';

class AppointmentdesignCubit extends Cubit<AppointmentdesignState> {
  AppointmentdesignCubit() : super(AppointmentdesignState());

  void changeStep(int step) {
    emit(state.copyWith(currentStep: step));
  }

  void nextStep() {
    if (state.currentStep < 2) {
      emit(state.copyWith(currentStep: state.currentStep + 1));
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      emit(state.copyWith(currentStep: state.currentStep - 1));
    }
  }

  void selectTime(String time) {
    emit(state.copyWith(selectedTime: time));
  }

  void selectType(int type) {
    emit(state.copyWith(appointmentType: type));
  }

  void selectPaymentMethod(int method) {
    emit(state.copyWith(paymentMethod: method));
  }

  void selectDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }

  // 🔵🔵 أهم إضافة — تحويل التاريخ + الوقت إلى 24 ساعة
  String? get formattedStartTime {
    if (state.selectedDate == null || state.selectedTime == null) return null;

    // example input: "1:00 PM"
    final inputFormat = DateFormat("h:mm a");
    final parsedTime = inputFormat.parse(state.selectedTime!);

    final fullDate = DateTime(
      state.selectedDate!.year,
      state.selectedDate!.month,
      state.selectedDate!.day,
      parsedTime.hour, // 24-hour
      parsedTime.minute,
    );

    return DateFormat("yyyy-MM-dd HH:mm").format(fullDate);
  }
}
