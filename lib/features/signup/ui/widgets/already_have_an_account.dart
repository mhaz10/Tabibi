import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:tabibi_app/core/helpers/extensions.dart';
import 'package:tabibi_app/core/theme/app_colors.dart';
import 'package:tabibi_app/core/theme/app_text_style.dart';

import '../../../../core/route/routes.dart';

class AlreadyHaveAnAccount extends StatelessWidget {
  const AlreadyHaveAnAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Already have an account?',
            style: AppTextStyle.font14Regular.copyWith(
                color: AppColors.black
            ),
          ),
          TextSpan(
            text: ' Login',
            style: AppTextStyle.font14Regular.copyWith(
                color: AppColors.blue
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
              context.pushReplacementNamed(Routes.login);
              },
          ),
        ],
      ),
    );
  }
}