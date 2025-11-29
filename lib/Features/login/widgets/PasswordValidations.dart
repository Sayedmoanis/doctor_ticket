import 'package:doctor_ticket/core/helpers/spacing.dart';
import 'package:doctor_ticket/core/theming/colors.dart';
import 'package:doctor_ticket/core/theming/styles.dart';
import 'package:flutter/material.dart';

class PasswordValidations extends StatelessWidget {
  final bool hasUppercase;
  final bool hasLowercase;
  final bool hasSpecialCharacters;
  final bool hasNumbers;
  final bool hasMinLength;

  const PasswordValidations({
    super.key,
    required this.hasUppercase,
    required this.hasLowercase,
    required this.hasSpecialCharacters,
    required this.hasNumbers,
    required this.hasMinLength,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildValidationRow("At least 1 lowercase letter", hasLowercase),
        verticalSpace(2),
        buildValidationRow("At least 1 uppercase letter", hasUppercase),
        verticalSpace(2),
        buildValidationRow("At least 1 special letter", hasSpecialCharacters),
        verticalSpace(2),
        buildValidationRow("At least 1 Number ", hasNumbers),
        verticalSpace(2),
        buildValidationRow("At least 8 character length", hasMinLength),
        verticalSpace(2),
      ],
    );
  }

  Widget buildValidationRow(String text, bool hasValidated) {
    return Row(
      children: [
        const CircleAvatar(radius: 2.5, backgroundColor: ColorManager.gray),
        horizontalSpace(10),
        Text(
          text,
          style: TextStyles.font13DarkBlueRegular.copyWith(
            decoration: hasValidated ? TextDecoration.lineThrough : null,
            decorationColor: Colors.green,
            decorationThickness: 2,
            color: hasValidated ? ColorManager.gray : ColorManager.darkBlue,
          ),
        ),
      ],
    );
  }
}
