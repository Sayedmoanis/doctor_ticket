part of 'appointment_Design_cubit.dart';

class AppointmentdesignState {
  final int currentStep;
  final String? selectedTime;
  final int appointmentType; // 0 = in person
  final int paymentMethod; // 0 = credit card
  final DateTime? selectedDate; // ← تم إضافة هذا

  AppointmentdesignState({
    this.currentStep = 0,
    this.selectedTime,
    this.appointmentType = 0,
    this.paymentMethod = 0,
    this.selectedDate, // ← تم إضافة هذا
  });

  AppointmentdesignState copyWith({
    int? currentStep,
    String? selectedTime,
    int? appointmentType,
    int? paymentMethod,
    DateTime? selectedDate, // ← تم إضافة هذا
  }) {
    return AppointmentdesignState(
      currentStep: currentStep ?? this.currentStep,
      selectedTime: selectedTime ?? this.selectedTime,
      appointmentType: appointmentType ?? this.appointmentType,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      selectedDate: selectedDate ?? this.selectedDate, // ← تم إضافة هذا
    );
  }
}
