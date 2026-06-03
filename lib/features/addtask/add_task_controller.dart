import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class AddTaskController extends GetxController {
  final selectedValue = ''.obs;

  IconData get icon {
    switch (selectedValue.value) {
      case 'work':
        return Icons.work_outline;
      case 'study':
        return Icons.school_outlined;
      case 'sport':
        return Icons.sports_gymnastics;
      default:
        return Icons.category_outlined;
    }
  }
}
