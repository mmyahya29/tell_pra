import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Widget attachmentwid (String? fileName){
  return Container(
    height: 90.h,
    width: 110.w,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15.r),
      border: Border.all(
        color: Colors.grey, // Border color
        width: 2, // Border width
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(20.0).r,
      child: Center(
        child: (fileName==null)?
        Icon(Icons.attach_file_rounded, color: Colors.grey, size: 50.r,)
            :Text(
          '${fileName}',
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 16.sp,
            color: Color(0xff8c8c8c),
          ),
        ),
      ),
    ),
  );
}

Widget attachmentwid2 (String? fileName){
  return Container(
    height: 40.h,
    width: 100.w,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(5.r),
      border: Border.all(
        color: Colors.grey, // Border color
        width: 1, // Border width
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5).r,
      child: Center(
        child: (fileName==null)?
        Row(
          children: [
            Text(
              'Attach File',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                color: Color(0xff8c8c8c),
              ),
            ),
            Expanded(child: SizedBox()),
            Icon(Icons.attach_file_rounded, color: Colors.grey, size: 20.r,),
          ],
        )
            :Text(
          '${fileName}',
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 16.sp,
            color: Color(0xff8c8c8c),
          ),
        ),
      ),
    ),
  );
}