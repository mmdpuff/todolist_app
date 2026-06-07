import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todolist/Core/constants/app_background.dart';

class ProgressTask extends StatelessWidget {
  const ProgressTask({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          systemOverlayStyle: SystemUiOverlayStyle.dark,
          backgroundColor: Colors.transparent,
          title: Hero(
            tag: "progress",
            child: Material(
              color: Colors.transparent,

              child: Text(
                "درحال انجام",
                style: TextStyle(fontSize: 19.sp, fontFamily: "VazirBold"),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
