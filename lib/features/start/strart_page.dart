import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import 'package:todolist/Core/constants/app_background.dart';
import 'package:todolist/Core/constants/app_colors.dart';
import 'package:todolist/Core/constants/app_string.dart';

import 'package:todolist/features/home/home_page.dart';

class StrartPage extends StatelessWidget {
  const StrartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 50,
            children: [
              SizedBox(
                width: 400.h,
                child: Lottie.asset(
                  "assets/lottie/Team of businessman.json",
                  repeat: true,
                ),
              ),
              SizedBox(height: 50),
              Column(
                spacing: 10,
                children: [
                  Text(
                    AppStrings.title,
                    style: TextStyle(
                      fontFamily: "VazirBold",
                      fontSize: 24.sp,
                      color: AppColors.title,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  Text(
                    AppStrings.description,
                    style: TextStyle(
                      fontFamily: "Vazir",
                      fontSize: 14.sp,
                      color: AppColors.subtitle,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              Container(
                width: 331.w,
                height: 52.w,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                      color: AppColors.shadow.withAlpha(20),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(500),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Get.offAll(HomePage(), transition: Transition.rightToLeft);
                  },

                  style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(AppColors.primary),

                    foregroundColor: WidgetStatePropertyAll(Colors.white),
                  ),

                  child: Text(
                    AppStrings.startButton,
                    style: TextStyle(
                      fontFamily: "VazirMedium",
                      fontSize: 19.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
