import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tell_pra/bottom_nav_bar.dart';
import 'package:tell_pra/data.dart';
import 'package:tell_pra/providers.dart';
import 'package:tell_pra/signup_screen/forgotpin.dart';
import 'package:tell_pra/signup_screen/signup.dart';
import '../login_model.dart';
import '../reusable/textfield.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Signin extends ConsumerStatefulWidget {
  const Signin({super.key});

  @override
  ConsumerState<Signin> createState() => _SigninState();
}

class _SigninState extends ConsumerState<Signin> {
  TextEditingController _controlleremail = TextEditingController();
  TextEditingController _controllerpin = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(loginNotifierProvider).loading;

    return Scaffold(
      body: Stack(
            children: [
              SingleChildScrollView(
                      child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 100.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 150.h,
                      width: 150.w,
                      child: Image.asset('assets/images/tellpra.png'),
                    ),
                    Container(
                      height: 150.h,
                      width: 150.w,
                      child: Image.asset('assets/images/tellpra2.png'),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Text(
                  'Sign In',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 42.sp,
                    color: Color(0xff000000),
                  ),
                ),
                SizedBox(height: 30.h),
                txtfield(context, _controlleremail, 'Email ID', 'example@example.com'),
                SizedBox(height: 20.h),
                txtfield(context, _controllerpin, 'Pin', 'User@1234'),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => Forgotpin(),
                          ),
                        );
                      },
                      child: Text(
                        "Forgot Pin",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: Color(0xff22409A),
                          decoration: TextDecoration.underline,
                          decorationThickness: 2,
                        ),
                      ),
                    ),
                    SizedBox(width: 20.w),
                  ],
                ),
                SizedBox(height: 20.h),
                Container(
                  height: 70.h,
                  width: MediaQuery.of(context).size.width - 40.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: ElevatedButton(
                    onPressed: () async {
                      final loginresp = await ref.read(loginNotifierProvider.notifier).login(
                        user('', _controlleremail.text, '', _controllerpin.text, '', ''),
                        ref, context
                      );

                      if (loginresp.responseCode == 200) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Login Successful'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                        // Delay for SnackBar to show
                        await Future.delayed(const Duration(seconds: 2));
                        saveuserData(loginresp.data!.user!.name.toString(), _controlleremail.text, _controllerpin.text);
                        saveuserToken(loginresp.data!.token.toString());
                        // Navigate to BottomNavBar
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => BottomNavBar(),
                          ),
                        );
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${loginresp.message}'),
                            duration: Duration(seconds: 5),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff22409A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'LOGIN',
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'I don\'t have an Account?',
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 14.sp,
                        color: Color(0xff000000),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => Signup(),
                          ),
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: Color(0xff22409A),
                          decoration: TextDecoration.underline,
                          decorationThickness: 2,
                        ),
                      ),
                    ),
                  ],
                )
              ],
                      ),
                    ),
              isLoading
                  ? Container(
                height: MediaQuery.of(context).size.height,
                color: Color(0x5E000000),
                child: Center(
                  child: Container(
                      height: 200.h,
                      width: 200.w,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: Colors.grey, width: 1.w)),
                      child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [CircularProgressIndicator(), Text('Loading...')],
                          ))),
                ),
              )
                  : SizedBox(),
            ],
          ),
    );
  }
}

