import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Widget dashboardwid(int col, int count, String title, IconData icon, int coli) {
  return Stack(
    children: [
      Positioned(
        top: 0.h,
        right: 0.w,
        child: Container(
          height: 100.h,
          width: 100.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(100.r),
                topRight: Radius.circular(20.r),
                bottomRight: Radius.circular(5.r),
                topLeft: Radius.circular(5.r)),
            color: Color(col),
          ),
          child: Column(
            children: [
              SizedBox(
                height: 15.h,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 35.w,
                  ),
                  Icon(
                    icon,
                    color: Color(coli),
                    size: 50.r,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      Container(
        height: 180.h,
        width: 170.w,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            color: Colors.transparent,
            border: Border.all(color: Colors.grey, width: 1.w)),
        child: Padding(
          padding: const EdgeInsets.all(20.0).r,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${count}',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 30.sp,
                  color: Color(0xff000000),
                ),
              ),
              Expanded(child: SizedBox()),
              Text(
                '${title}',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 18.sp,
                  color: Color(0xff000000),
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
