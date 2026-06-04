import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:todolist/Core/constants/app_colors.dart';
import 'package:todolist/Core/constants/space_widget.dart';
import 'package:todolist/Core/utils/widget_app.dart';
import 'package:todolist/features/addtask/add_task_controller.dart';
import 'package:todolist/features/addtask/add_task_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // floatingActionButtonLocation: ExpandableFab.location,
      // floatingActionButton: ExpandableFab(
      //   openButtonBuilder: RotateFloatingActionButtonBuilder(
      //     child: const Icon(Icons.menu),
      //     fabSize: ExpandableFabSize.regular,
      //     foregroundColor: Colors.white,
      //     backgroundColor: AppColors.primary,
      //     shape: const CircleBorder(),
      //   ),
      //   type: ExpandableFabType.up,
      //   overlayStyle: ExpandableFabOverlayStyle(
      //     color: Colors.white.withOpacity(0.9),
      //   ),
      //   childrenAnimation: ExpandableFabAnimation.none,

      //   duration: Duration(milliseconds: 400),
      //   children: [
      //     Row(
      //       children: [
      //         FloatingActionButton.small(
      //           backgroundColor: const Color.fromARGB(255, 121, 95, 199),
      //           heroTag: null,
      //           onPressed: null,
      //           child: Icon(Icons.assignment_add, color: Colors.white),
      //         ),
      //         SizedBox(width: 20),

      //         Text('اضافه کردن گروه'),
      //       ],
      //     ),
      //     Row(
      //       children: [
      //         FloatingActionButton.small(
      //           backgroundColor: const Color.fromARGB(255, 121, 95, 199),
      //           heroTag: null,
      //           onPressed: () => Get.to(AddTaskPage()),
      //           child: Icon(Icons.task, color: Colors.white),
      //         ),
      //         SizedBox(width: 20),

      //         Text("اضافه کردن تسک"),
      //       ],
      //     ),
      //   ],
      // ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(AddTaskPage()),
        child: const Icon(Icons.add, color: Colors.white),
        backgroundColor: Colors.deepPurple,
        elevation: 10,
        shape: const CircleBorder(),
      ),
      backgroundColor: Color(0xff5F33E1),
      body: _Body(),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// HEADER
        SafeArea(
          bottom: false,
          child: SizedBox(
            height: 60,
            child: Center(
              child: RichText(
                textDirection: TextDirection.rtl,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'امروز ',
                      style: TextStyle(
                        fontSize: 20.15.sp,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        fontFamily: 'VazirBold',
                      ),
                    ),
                    TextSpan(
                      text: '۲۵ اردیبهشت',
                      style: TextStyle(
                        fontSize: 20.15.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFFFAFAFA),
                        fontFamily: 'Vazir',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        /// WHITE CONTAINER
        Expanded(
          child: Container(
            width: double.infinity,

            decoration: BoxDecoration(
              color: Color(0xffF6F6F6),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32.w),
                topRight: Radius.circular(32.w),
              ),
            ),

            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32.w),
                topRight: Radius.circular(32.w),
              ),

              child: Stack(
                alignment: AlignmentGeometry.center,
                children: [
                  Positioned(
                    top: -120,
                    left: -100,
                    child: _blurCircle(
                      size: 260,
                      color: const Color(0xffEDF046),
                    ),
                  ),

                  Positioned(
                    top: 100,
                    right: -120,
                    child: _blurCircle(
                      size: 240,
                      color: const Color(0xff2555FF),
                    ),
                  ),

                  Positioned(
                    bottom: -150,
                    left: 40,
                    child: _blurCircle(
                      size: 320,
                      color: const Color(0xff46BDF0),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 20,
                    children: [
                      10.height,
                      StatusProgressBar(),
                      SizedBox(
                        width: 331.w,

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            StatusCard(
                              title: "امروز",
                              status: "۲۰",
                              textColor: Color(0xff2979A9),
                              boxColor: Color(0xffDEF0FF),
                              borderColor: Color(0xffE0EFFF),
                            ),
                            StatusCard(
                              title: "انجام شده",
                              status: "۲۰",
                              textColor: Color(0xff349142),
                              boxColor: Color(0xffDEF8E1),
                              borderColor: Color(0xffD8EFE0),
                            ),
                            StatusCard(
                              title: "انجام نشده",
                              status: "۲۰",
                              textColor: Color(0xffC09F46),
                              boxColor: Color(0xffFDF3DD),
                              borderColor: Color(0xffF8F5DF),
                            ),
                          ],
                        ),
                      ),
                      GroupTaskList(),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _blurCircle({required double size, required Color color}) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withOpacity(0.18),
        ),
      ),
    );
  }
}
