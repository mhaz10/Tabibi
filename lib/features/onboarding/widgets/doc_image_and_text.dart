import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tabibi_app/core/theme/app_colors.dart';
import 'package:tabibi_app/core/theme/app_text_style.dart';
import 'package:tabibi_app/core/utils/app_images.dart';

class DocImageAndText extends StatelessWidget {
  const DocImageAndText({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset(AppImages.background),
        Container(
          foregroundDecoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.white,
                AppColors.white.withValues(alpha: 0.0)
              ],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              stops: const [0.14, 0.4],
            )
          ),
          child: Image.asset(AppImages.doctor),
        ),
        Positioned(
          bottom: 30,
          left: 0,
          right: 0,
          child: Text(
            'Best Doctor \n Appointment App',
            textAlign: TextAlign.center,
            style: AppTextStyle.font32Bold.copyWith(
              height: 1.4
            ),
          ),
        )
      ],
    );
  }
}
