import 'package:flutter/material.dart';
import 'package:tabibi_app/core/theme/app_text_style.dart';

class TermsAndConditionsText extends StatelessWidget {
  const TermsAndConditionsText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: 'By logging, you agree to our',
            style: AppTextStyle.font14Regular,
          ),
          TextSpan(
            text: ' Terms & Conditions',
            style: AppTextStyle.font14Regular.copyWith(
              color: Colors.black,
            ),
          ),
          TextSpan(
            text: ' and',
            style: AppTextStyle.font14Regular.copyWith(
              height: 1.5
            ),
          ),
          TextSpan(
            text: ' Privacy Policy',
            style: AppTextStyle.font14Regular.copyWith(
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}