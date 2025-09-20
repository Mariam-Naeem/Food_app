import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/router/router_generator.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(430, 932),
      splitScreenMode: false,
      minTextAdapt: true,
      child: MaterialApp.router(
        routerConfig: GenerateRoute.router,
        debugShowCheckedModeBanner: false,
        title: "food App",
      ),
    );
  }
}
