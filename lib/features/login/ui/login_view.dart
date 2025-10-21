import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabibi_app/core/helpers/spacing.dart';
import 'package:tabibi_app/core/theme/app_colors.dart';
import 'package:tabibi_app/core/theme/app_text_style.dart';
import 'package:tabibi_app/core/widgets/app_text_button.dart';
import 'package:tabibi_app/core/widgets/app_text_form_field.dart';
import 'package:tabibi_app/features/login/data/models/login_request_body.dart';
import 'package:tabibi_app/features/login/logic/login_cubit.dart';
import 'package:tabibi_app/features/login/ui/widgets/dont_have_account_text.dart';
import 'package:tabibi_app/features/login/ui/widgets/email_and_password.dart';
import 'package:tabibi_app/features/login/ui/widgets/login_bloc_listener.dart';
import 'package:tabibi_app/features/login/ui/widgets/terms_and_conditions_text.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(
            horizontal: 30.w,
            vertical: 30.h,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome Back',
                  style: AppTextStyle.font24Bold.copyWith(
                    color: AppColors.blue,
                  ),
                ),
                verticalSpace(8),
                Text(
                  'We\'re excited to have you back, can\'t wait to see what you\'ve been up to since you last logged in.',
                  style: AppTextStyle.font14Regular,
                ),
                verticalSpace(36),
                Column(
                  children: [
                    const EmailAndPassword(),
                    verticalSpace(24),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(
                        'Forget Password',
                        style: AppTextStyle.font14Regular.copyWith(
                          color: AppColors.blue,
                        ),
                      ),
                    ),
                    verticalSpace(40),
                    AppTextButton(
                      buttonText: 'Login',
                      textStyle: AppTextStyle.font16Medium,
                      onPressed: () {
                        ValidateThenDoLogin(context);
                      },
                    ),
                    verticalSpace(16),
                    const TermsAndConditionsText(),
                    verticalSpace(60),
                    const DontHaveAccountText(),
                    const LoginBlocListener(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void ValidateThenDoLogin(BuildContext context) {
    if (context.read<LoginCubit>().formKey.currentState!.validate()) {
      context.read<LoginCubit>().emitLoginStates(
        LoginRequestBody(
          email: context.read<LoginCubit>().emailController.text,
          password: context.read<LoginCubit>().passwordController.text,
        )
      );
    }
  }
}
