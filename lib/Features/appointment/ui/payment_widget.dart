import 'package:doctor_ticket/Features/appointment/logic/appointmentcubitdesign/appointment_Design_cubit.dart';
import 'package:doctor_ticket/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentWidget extends StatelessWidget {
  const PaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppointmentdesignCubit, AppointmentdesignState>(
      builder: (context, state) {
        var cubit = context.read<AppointmentdesignCubit>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text("Payment Method", style: TextStyles.font18darkBlueBold),
            const SizedBox(height: 16),

            // ---------- Credit Card Main Option ----------
            RadioListTile(
              value: 0,
              activeColor: Colors.blue,
              groupValue: state.paymentMethod,
              title: const Text("Credit Card"),
              onChanged: (v) => cubit.selectPaymentMethod(v!),
            ),

            // ---------- List of Cards under Credit Card ----------
            if (state.paymentMethod == 0) // يظهر فقط عند اختيار Credit Card
              Padding(
                padding: const EdgeInsets.only(left: 32),
                child: Column(
                  children: [
                    _cardOption(
                      cubit: cubit,
                      value: 10,
                      groupValue: state.paymentMethod,
                      name: "Master Card",
                      imageUrl:
                          "https://upload.wikimedia.org/wikipedia/commons/0/04/Mastercard-logo.png",
                    ),
                    _cardOption(
                      cubit: cubit,
                      value: 11,
                      groupValue: state.paymentMethod,
                      name: "American Express",
                      imageUrl:
                          "https://cdn-icons-png.flaticon.com/128/5968/5968245.png",
                    ),
                    _cardOption(
                      cubit: cubit,
                      value: 12,
                      groupValue: state.paymentMethod,
                      name: "Capital One",
                      imageUrl:
                          "https://cdn-icons-png.flaticon.com/128/8983/8983163.png",
                    ),
                    _cardOption(
                      cubit: cubit,
                      value: 13,
                      groupValue: state.paymentMethod,
                      name: "Barclays",
                      imageUrl:
                          "https://1000logos.net/wp-content/uploads/2016/10/Barclays-Logo-768x432.png",
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 16),

            // ---------- Other Payment Methods ----------
            RadioListTile(
              value: 1,
              activeColor: Colors.blue,
              groupValue: state.paymentMethod,
              title: const Text("PayPal"),
              onChanged: (v) => cubit.selectPaymentMethod(v!),
            ),
            RadioListTile(
              value: 2,
              activeColor: Colors.blue,
              groupValue: state.paymentMethod,
              title: const Text("Bank Transfer"),
              onChanged: (v) => cubit.selectPaymentMethod(v!),
            ),

            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: cubit.nextStep,
              child: const Text(
                "Continue",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _cardOption({
    required AppointmentdesignCubit cubit,
    required int value,
    required int groupValue,
    required String name,
    required String imageUrl,
  }) {
    return RadioListTile(
      value: value,
      groupValue: groupValue,
      activeColor: Colors.blue,
      title: Row(
        children: [
          Image.network(
            imageUrl,
            width: 40,
            height: 25,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.credit_card),
          ),
          const SizedBox(width: 8),
          Text(name),
        ],
      ),
      onChanged: (v) => cubit.selectPaymentMethod(v!),
    );
  }
}
