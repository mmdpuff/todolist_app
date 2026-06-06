import 'dart:ui';

import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// پس‌زمینه سفید
        Container(color: Color(0xffF6F6F6)),

        /// دایره بالا چپ
        Positioned(
          top: -120,
          left: -100,
          child: _blurCircle(size: 260, color: const Color(0xffEDF046)),
        ),

        /// دایره بالا راست
        Positioned(
          top: 100,
          right: -120,
          child: _blurCircle(size: 240, color: const Color(0xff2555FF)),
        ),

        /// دایره پایین
        Positioned(
          bottom: -150,
          left: 40,
          child: _blurCircle(size: 320, color: const Color(0xff46BDF0)),
        ),

        child,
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
