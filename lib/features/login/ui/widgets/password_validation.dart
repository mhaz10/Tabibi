import 'package:flutter/material.dart';
import 'package:tabibi_app/core/theme/app_colors.dart';
import 'package:tabibi_app/core/theme/app_text_style.dart';

import '../../../../core/helpers/spacing.dart';

class PasswordValidation extends StatelessWidget {
  const PasswordValidation({super.key, required this.hasLowercase, required this.hasUppercase, required this.hasNumber, required this.hasSpecialCharacter, required this.hasMinLength});

  final bool hasLowercase;
  final bool hasUppercase;
  final bool hasNumber;
  final bool hasSpecialCharacter;
  final bool hasMinLength;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildValidationRow('At least 1 lowercase letter', hasLowercase),
        verticalSpace(2),
        buildValidationRow('At least 1 uppercase letter', hasUppercase),
        verticalSpace(2),
        buildValidationRow('At least one special character', hasSpecialCharacter),
        verticalSpace(2),
        buildValidationRow('At least 1 number', hasNumber),
        verticalSpace(2),
        buildValidationRow('At least 8 characters', hasMinLength),
      ],
    );
  }

  Widget buildValidationRow(String text, bool hasValidation) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 2.5,
          backgroundColor: Colors.grey,
        ),
        horizontalSpace(6),
        Text(text, style: AppTextStyle.font14Regular.copyWith(
          color: hasValidation ? AppColors.grey: AppColors.black,
          decorationThickness: 2,
          decorationColor: Colors.green,
          decoration: hasValidation ? TextDecoration.lineThrough : null,
        ),)
      ],
    );
  }
}
