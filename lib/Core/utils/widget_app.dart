import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:todolist/Core/constants/app_colors.dart';
import 'package:todolist/Core/constants/space_widget.dart';
import 'package:todolist/features/inprogress/progress_task.dart';

class StatusCard extends StatelessWidget {
  final String title;
  final String status;
  final Color textColor;
  final Color boxColor;
  final Color borderColor;
  const StatusCard({
    super.key,
    required this.title,
    required this.status,
    required this.textColor,
    required this.boxColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80.w,
      height: 67.w,
      child: Stack(
        alignment: AlignmentGeometry.center,
        children: [
          Positioned(
            top: 0,
            right: 0,
            left: 0,
            child: Container(
              alignment: Alignment.topCenter,
              width: 80.w,
              height: 51.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: borderColor, width: 1),
                color: boxColor,
              ),
              child: Container(
                alignment: Alignment.center,
                width: 80.w,
                height: 35.w,
                child: Text(
                  title,
                  style: TextStyle(
                    color: textColor,
                    fontFamily: "VazirBold",
                    fontSize: 13.15.sp,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              alignment: Alignment.center,

              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Text(
                status,
                style: TextStyle(
                  color: textColor,
                  fontFamily: "VazirMedium",
                  fontSize: 15.15.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GroupTaskList extends StatelessWidget {
  const GroupTaskList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              Text(
                "لیست تسک ها",
                style: TextStyle(fontSize: 19.sp, fontFamily: "VazirBold"),
              ),
              SizedBox(width: 10.w),
              Container(
                width: 16.w,
                height: 16.w,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffEEE9FF),
                ),
                alignment: Alignment.center,
                child: Text("${2}", style: TextStyle(fontSize: 11.sp)),
              ),
            ],
          ),
        ),

        12.height,

        ListView.separated(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          itemCount: 2,
          separatorBuilder: (_, __) => SizedBox(height: 8.h),
          itemBuilder: (context, index) {
            return Container(
              width: 331.w,
              height: 94.w,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "بوم بوم بوم",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Color(0xff24252C),
                        ),
                      ),
                      Text(
                        "اره خلاصه ک ",
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Color(0xff958DA5),
                        ),
                      ),
                      Text("09:00"),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 13, vertical: 1),
                    decoration: BoxDecoration(
                      color: Color(0xffEDE8FF),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      "درحال انجام",
                      style: TextStyle(color: Color(0xff5F33E1)),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class InProgressGroupTask extends StatelessWidget {
  const InProgressGroupTask({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 156.w,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Row(
                  children: [
                    Hero(
                      tag: "progress",
                      child: Material(
                        color: Colors.transparent,

                        child: Text(
                          "درحال انجام",
                          style: TextStyle(
                            fontSize: 19.sp,
                            fontFamily: "VazirBold",
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Container(
                      width: 16.w,
                      height: 16.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xffEEE9FF),
                      ),
                      alignment: Alignment.center,
                      child: Text("۵", style: TextStyle(fontSize: 11.sp)),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () => Get.to(ProgressTask()),
                  child: Text(
                    "مشاهده همه",
                    style: TextStyle(fontSize: 12.sp, color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10.h),

          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemCount: 5,
              separatorBuilder: (_, __) => SizedBox(height: 8.h),
              itemBuilder: (context, index) {
                return Container(
                  width: 202.w,
                  margin: EdgeInsets.only(left: 20),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.center,
                  // child: Text(
                  //   "آیتم ${index + 1}",
                  //   style: TextStyle(color: Colors.white, fontSize: 16.sp),
                  // ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class StatusProgressBar extends StatelessWidget {
  const StatusProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 331.w,
      height: 146.w,
      decoration: BoxDecoration(
        color: Color(0xff5F33E1),
        borderRadius: BorderRadius.circular(24.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            "کارهای امروزت رو\nحسابی پیش بردی!",
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.white,
              fontFamily: "Vazir",
            ),
          ),
          CircularPercentIndicator(
            radius: 38.w,
            lineWidth: 8.w,
            percent: 0.75,
            animation: true,
            animationDuration: 600,
            circularStrokeCap: CircularStrokeCap.round,
            backgroundColor: Colors.white.withOpacity(0.15),
            progressColor: const Color(0xFFEAE6FF),
            center: Text(
              "۸۵%",
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
                fontFamily: "Vazir",
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TextBoxPrimary extends StatelessWidget {
  const TextBoxPrimary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 26),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(36),
        boxShadow: [BoxShadow()],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "عنوان",
              style: TextStyle(fontSize: 14.sp, color: Color(0xff7A7688)),
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            cursorColor: const Color(0xff1F1F29),
            style: TextStyle(
              fontSize: 18.sp,
              color: Color(0xff1F1F29),
              height: 1,
            ),
            decoration: InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              hintText: "چیزی تایپ کنید",
              hintStyle: TextStyle(
                fontSize: 18.sp,
                color: Color.fromARGB(255, 152, 152, 156),
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
