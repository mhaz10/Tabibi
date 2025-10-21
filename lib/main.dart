import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabibi_app/core/route/app_router.dart';
import 'package:tabibi_app/core/route/routes.dart';
import 'package:tabibi_app/core/theme/app_colors.dart';

import 'core/di/dependency_injection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupGetIt();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppColors.blue,
          scaffoldBackgroundColor: AppColors.white
        ),
        initialRoute: Routes.onboarding,
        onGenerateRoute: AppRouter.generateRoute,
      )
    );
  }
}
