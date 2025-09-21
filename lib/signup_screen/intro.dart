import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tell_pra/signup_screen/signup.dart';

class Intro extends ConsumerStatefulWidget {
  const Intro({super.key});

  @override
  ConsumerState<Intro> createState() => _IntroState();
}

class _IntroState extends ConsumerState<Intro> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            // SizedBox(
            //   height: 60.h,
            // ),
            Expanded(
              child: Container(
                height: 380.h,
                width: 380.w,
                child: Image.asset('assets/images/introimage.png'),
              ),
            ),
            // SizedBox(
            //   height: 30.h,
            // ),
            Container(
              height: MediaQuery.of(context).size.height / 2,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                Color(0xff22409A),
                Color(0xff3468f4),
                Color(0xff6A8FFF),
                Color(0xff6A8FFF),
              ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
              child: Padding(
                padding: const EdgeInsets.all(20.0).r,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 60.h,
                    ),
                    Text(
                      'No More Queues',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 36.sp,
                        color: Color(0xffffffff),
                      ),
                    ),
                    Text(
                      'Get your complaints registered online and get the fast response. No more hustle standing in long queues.',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 18.sp,
                        color: Color(0xffffffff),
                      ),
                      maxLines: 5,
                      textAlign: TextAlign.center,
                    ),
                    Expanded(
                      child: SizedBox(
                      ),
                    ),
                    Container(
                      height: 70.h,
                      width: 280.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => Signup(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                10.0), // Circular border radius
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'GET STARTED',
                              style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w300,
                                  color: Color(0xff22409A)),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,)
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
