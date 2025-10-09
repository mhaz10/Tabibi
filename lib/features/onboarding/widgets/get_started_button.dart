import 'package:flutter/material.dart';
import 'package:tabibi_app/core/helpers/extensions.dart';
import 'package:tabibi_app/core/theme/app_text_style.dart';

import '../../../core/route/routes.dart';
import '../../../core/theme/app_colors.dart';

class GetStartedButton extends StatelessWidget {
  const GetStartedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(AppColors.blue),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: MaterialStateProperty.all(const Size(double.infinity, 52)),
        shape: MaterialStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)
          )
        )
      ),
      onPressed: () {
        context.pushNamed(Routes.login);
      },
      child: Text('Get Started', style: AppTextStyle.font16semiBold),
    );
  }
}
