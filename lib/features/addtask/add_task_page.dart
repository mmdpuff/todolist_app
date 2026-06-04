import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:todolist/Core/constants/app_background.dart';
import 'package:todolist/Core/constants/app_colors.dart';
import 'package:todolist/features/addtask/add_task_controller.dart';

class AddTaskPage extends StatelessWidget {
  const AddTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    final _controller = Get.put(AddTaskController());
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          systemOverlayStyle: SystemUiOverlayStyle.dark,
          backgroundColor: Colors.transparent,
          title: Text(
            "اضافه کردن تسک",
            style: TextStyle(fontSize: 19.sp, color: Colors.black),
          ),
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              spacing: 20,
              children: [
                TextField(
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                    label: Text("عنوان"),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade500),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                TextField(
                  maxLines: 5,
                  minLines: 3,
                  textAlignVertical: TextAlignVertical.top,
                  decoration: InputDecoration(
                    labelText: "توضیحات",
                    alignLabelWithHint: true,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey.shade500),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),

                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                  ),
                ),

                TextField(
                  readOnly: true,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                    hint: Text("تاریخ"),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade500),
                      borderRadius: BorderRadius.circular(20),
                    ),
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











// Obx(
//                   () => DropdownMenu<String>(
//                     width: double.infinity,

//                     leadingIcon: Icon(_controller.icon),

//                     trailingIcon: const Icon(Icons.keyboard_arrow_down_rounded),

//                     initialSelection: _controller.selectedValue.value.isEmpty
//                         ? null
//                         : _controller.selectedValue.value,

//                     hintText: "انتخاب دسته",

//                     inputDecorationTheme: InputDecorationTheme(
//                       // filled: true,
//                       // fillColor: Colors.grey.shade100,
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(20),
//                         borderSide: BorderSide.none,
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(20),
//                         borderSide: BorderSide(color: Colors.grey.shade500),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(20),
//                         borderSide: const BorderSide(
//                           color: Colors.blue,
//                           width: 2,
//                         ),
//                       ),
//                     ),

//                     menuStyle: MenuStyle(
//                       shape: WidgetStatePropertyAll(
//                         RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                       ),
//                       elevation: const WidgetStatePropertyAll(10),
//                     ),

//                     onSelected: (value) {
//                       if (value != null) {
//                         _controller.selectedValue.value = value;
//                       }
//                     },

//                     dropdownMenuEntries: const [
//                       DropdownMenuEntry(
//                         value: 'work',
//                         label: 'کار',
//                         leadingIcon: Icon(Icons.work_outline),
//                       ),
//                       DropdownMenuEntry(
//                         value: 'study',
//                         label: 'درس',
//                         leadingIcon: Icon(Icons.school_outlined),
//                       ),
//                       DropdownMenuEntry(
//                         value: 'sport',
//                         label: 'ورزش',
//                         leadingIcon: Icon(Icons.sports_gymnastics),
//                       ),
//                     ],
//                   ),
//                 ),


// Obx(
                //   () => AnimatedContainer(
                //     duration: const Duration(milliseconds: 350),
                //     curve: Curves.easeInOut,
                //     padding: EdgeInsets.all(14.r),

                //     decoration: BoxDecoration(
                //       color: Colors.white,
                //       borderRadius: BorderRadius.circular(30.r),
                //       boxShadow: [
                //         BoxShadow(
                //           color: Colors.black.withOpacity(0.05),
                //           blurRadius: 20,
                //           offset: const Offset(0, 10),
                //         ),
                //       ],
                //     ),

                //     child: Column(
                //       mainAxisSize: MainAxisSize.min,
                //       children: [
                //         /// HEADER
                //         InkWell(
                //           borderRadius: BorderRadius.circular(24.r),
                //           onTap: controller.toggle,

                //           child: AnimatedContainer(
                //             duration: const Duration(milliseconds: 250),
                //             padding: EdgeInsets.symmetric(
                //               horizontal: 18.w,
                //               vertical: 16.h,
                //             ),

                //             decoration: BoxDecoration(
                //               borderRadius: BorderRadius.circular(24.r),
                //               gradient: LinearGradient(
                //                 colors: [
                //                   const Color(0xff8B5CF6),
                //                   const Color(0xffA855F7),
                //                 ],
                //               ),
                //             ),

                //             child: Row(
                //               children: [
                //                 Container(
                //                   width: 48.w,
                //                   height: 48.w,

                //                   decoration: BoxDecoration(
                //                     color: Colors.white.withOpacity(0.2),
                //                     shape: BoxShape.circle,
                //                   ),

                //                   child: Icon(
                //                     controller.selectedItem.value.icon,
                //                     color: Colors.white,
                //                     size: 24.sp,
                //                   ),
                //                 ),

                //                 SizedBox(width: 14.w),

                //                 Expanded(
                //                   child: Column(
                //                     crossAxisAlignment:
                //                         CrossAxisAlignment.start,

                //                     children: [
                //                       Text(
                //                         "دسته بندی",
                //                         style: TextStyle(
                //                           color: Colors.white.withOpacity(0.7),
                //                           fontSize: 12.sp,
                //                         ),
                //                       ),

                //                       SizedBox(height: 3.h),

                //                       Text(
                //                         controller.selectedItem.value.title,
                //                         style: TextStyle(
                //                           color: Colors.white,
                //                           fontSize: 17.sp,
                //                           fontWeight: FontWeight.bold,
                //                         ),
                //                       ),
                //                     ],
                //                   ),
                //                 ),

                //                 AnimatedRotation(
                //                   turns: controller.isOpen.value ? 0.5 : 0,

                //                   duration: const Duration(milliseconds: 300),

                //                   child: Icon(
                //                     Icons.keyboard_arrow_down_rounded,
                //                     color: Colors.white,
                //                     size: 30.sp,
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ),
                //         ),

                //         /// LIST
                //         AnimatedCrossFade(
                //           duration: const Duration(milliseconds: 350),
                //           crossFadeState: controller.isOpen.value
                //               ? CrossFadeState.showFirst
                //               : CrossFadeState.showSecond,

                //           firstChild: Padding(
                //             padding: EdgeInsets.only(top: 14.h),

                //             child: Column(
                //               children: List.generate(controller.items.length, (
                //                 index,
                //               ) {
                //                 final item = controller.items[index];

                //                 final isSelected =
                //                     controller.selectedItem.value == item;

                //                 return Padding(
                //                   padding: EdgeInsets.only(bottom: 10.h),

                //                   child: InkWell(
                //                     borderRadius: BorderRadius.circular(20.r),

                //                     onTap: () {
                //                       controller.selectItem(item);
                //                     },

                //                     child: AnimatedContainer(
                //                       duration: const Duration(
                //                         milliseconds: 250,
                //                       ),

                //                       padding: EdgeInsets.symmetric(
                //                         horizontal: 14.w,
                //                         vertical: 14.h,
                //                       ),

                //                       decoration: BoxDecoration(
                //                         color: isSelected
                //                             ? const Color(0xffF3E8FF)
                //                             : const Color(0xffF8FAFC),

                //                         borderRadius: BorderRadius.circular(
                //                           20.r,
                //                         ),

                //                         border: Border.all(
                //                           color: isSelected
                //                               ? const Color(0xffA855F7)
                //                               : Colors.transparent,
                //                         ),
                //                       ),

                //                       child: Row(
                //                         children: [
                //                           Container(
                //                             width: 44.w,
                //                             height: 44.w,

                //                             decoration: BoxDecoration(
                //                               color: isSelected
                //                                   ? const Color(0xffA855F7)
                //                                   : Colors.white,

                //                               shape: BoxShape.circle,
                //                             ),

                //                             child: Icon(
                //                               item.icon,
                //                               color: isSelected
                //                                   ? Colors.white
                //                                   : Colors.black87,

                //                               size: 22.sp,
                //                             ),
                //                           ),

                //                           SizedBox(width: 14.w),

                //                           Expanded(
                //                             child: Text(
                //                               item.title,
                //                               style: TextStyle(
                //                                 fontSize: 15.sp,
                //                                 fontWeight: FontWeight.w600,
                //                               ),
                //                             ),
                //                           ),

                //                           if (isSelected)
                //                             Icon(
                //                               Icons.check_circle,
                //                               color: const Color(0xffA855F7),
                //                               size: 24.sp,
                //                             ),
                //                         ],
                //                       ),
                //                     ),
                //                   ),
                //                 );
                //               }),
                //             ),
                //           ),

                //           secondChild: const SizedBox(),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),

                // TextBoxPrimary(),
                // TextBoxPrimary(),