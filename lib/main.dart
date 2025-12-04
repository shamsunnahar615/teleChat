import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:telechat/Dependency.dart';
import 'package:telechat/appRout.dart';

void main() {
  DependencyInjection di =DependencyInjection();
  di.dependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
        builder: (context, child) {
      return GetMaterialApp(
            themeMode: ThemeMode.system,
            debugShowCheckedModeBanner: false,
            defaultTransition: Transition.fadeIn,
            transitionDuration: const Duration(milliseconds: 200),
            initialRoute: AppRoute.spleshScreen,
            navigatorKey: Get.key,
            getPages: AppRoute.routes,
          );
        }
    );
  }
}


