import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tell_pra/main.dart';
import 'package:tell_pra/providers.dart';
import 'package:tell_pra/signup_screen/signin.dart';

void showAlertDialog(BuildContext context, WidgetRef ref) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Logout'),
        content: Column(
          mainAxisSize: MainAxisSize.min, // Make the dialog compact
          children: [
            Text('Are you sure you want to\nlogout of your account?'),
          ],
        ),
        actions: [
          // Use a Row for the buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Space buttons evenly
            children: [
              // "No" Button
              Container(
                height: 40.h,
                width: 90.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  border: Border.all(
                    color: Color(0xff22409A),
                    width: 1.w
                  )
                ),
                child: ElevatedButton(
                  onPressed: () {
                    deleteuser();
                    Navigator.of(context).pop();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Signin()),
                    );
                    ref.invalidate(dashboardStatsProvider);
                    ref.invalidate(getcomplaintProvider);
                  },
                  style: ElevatedButton.styleFrom(
                    // backgroundColor: Color(0xff22409A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Yes',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff22409A),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // "Yes" Button
              Container(
                height: 40.h,
                width: 90.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    // Add your logout functionality here
                    Navigator.of(context).pop(); // Close the dialog
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff22409A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'No',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}

