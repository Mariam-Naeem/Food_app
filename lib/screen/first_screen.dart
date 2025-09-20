import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/router/appRouter.dart';
import 'package:food_app/widget/space.dart';
import 'package:go_router/go_router.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 164, 239, 204),
      body: SingleChildScrollView(
        child: Container(
          color: const Color.fromARGB(255, 164, 239, 204),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                heightSpace(22),
                SizedBox(
                  height: 200,
                  child: Image.asset('assets/food-removebg-preview.png'),
                ),
                heightSpace(33),
                Center(
                  child: SizedBox(
                    width: 300.h,
                    child: Text(
                      'Discover Delicious Recipes',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 27.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                heightSpace(22),
                Center(
                  child: SizedBox(
                    width: 300.h,
                    child: Text(
                      'Explore a variety of meals with detailed cooking instructions and beautiful images.',
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 20.sp,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                heightSpace(22),
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                      Colors.green[500],
                    ),
                    minimumSize: MaterialStateProperty.all(Size(190.w, 50.h)),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.h),
                      ),
                    ),
                  ),
                  onPressed: () {
                    GoRouter.of(context).pushNamed(AppRoute.homeScrren);
                  },
                  child: Text(
                    "Let's Explore",
                    style: TextStyle(fontSize: 22.sp),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
