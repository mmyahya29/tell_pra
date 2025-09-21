import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tell_pra/main.dart';
import 'package:tell_pra/reusable/textfield.dart';
import 'package:tell_pra/signup_screen/signin.dart';
import 'package:http/http.dart';
import '../data.dart';
import '../providers.dart';

class Signup extends ConsumerStatefulWidget {
  const Signup({super.key});

  @override
  ConsumerState<Signup> createState() => _SignupState();
}

class _SignupState extends ConsumerState<Signup> {
  Gender? _selectedGender;

  TextEditingController _controllername = TextEditingController();
  TextEditingController _controllercnic = TextEditingController();
  TextEditingController _controlleremail = TextEditingController();
  TextEditingController _controllerphno = TextEditingController();
  TextEditingController _controllerpin = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var _user = ref.watch(userProvider);

    final IsLoading = ref.watch(signuploadingProvider);

    final _formKey = GlobalKey<FormState>();
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Padding(
              padding: const EdgeInsets.all(20.0).r,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 80.h,
                    ),
                    Text(
                      'Sign Up',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 36.sp,
                        color: Color(0xff000000),
                      ),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    txtfield(context, _controllername, 'Name', 'Muhammad Ali'),
                    SizedBox(
                      height: 10.h,
                    ),
                    txtfield(
                        context, _controllercnic, 'CNIC', 'xxxxx-xxxxxxx-x'),
                    SizedBox(
                      height: 10.h,
                    ),
                    txtfield(context, _controllerphno, 'Phone Number',
                        'xxxxxxxxxxx'),
                    SizedBox(
                      height: 10.h,
                    ),
                    txtfield(context, _controlleremail, 'Email ID',
                        'example@example.com'),
                    SizedBox(
                      height: 10.h,
                    ),
                    Container(
                      height: 70.h,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: Colors.grey, // Border color
                          width: 2, // Border width
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: ListTile(
                              contentPadding: EdgeInsets.zero, // Remove padding
                              title: const Text('Male'),
                              leading: Radio<Gender>(
                                activeColor: Colors.blueAccent,
                                value: Gender.male,
                                groupValue: _selectedGender,
                                onChanged: (Gender? value) {
                                  setState(() {
                                    _selectedGender = value;
                                  });
                                },
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              contentPadding: EdgeInsets.zero, // Remove padding
                              title: const Text('Female'),
                              leading: Radio<Gender>(
                                activeColor: Colors.blueAccent,
                                value: Gender.female,
                                groupValue: _selectedGender,
                                onChanged: (Gender? value) {
                                  setState(() {
                                    _selectedGender = value;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    txtfield(context, _controllerpin, 'Pin', 'User@1234'),
                    SizedBox(
                      height: 20.h,
                    ),
                    Container(
                      height: 70.h,
                      width: MediaQuery.of(context).size.width - 40.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: ElevatedButton(
                        onPressed: () async {
                          ref
                              .read(signuploadingProvider.notifier)
                              .startLoading();
                          _user = ref.read(userProvider.notifier).setuser(user(
                              _controllername.text,
                              _controlleremail.text,
                              _controllerphno.text,
                              _controllerpin.text,
                              _selectedGender.toString(),
                              _controllercnic.text));
                          Response res = await ref
                              .read(signupNotifierProvider.notifier)
                              .signup(_user, ref);
                          ref
                              .read(signuploadingProvider.notifier)
                              .stopLoading();
                          if (res.statusCode == 200) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Account Created Successfully'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                            await Future.delayed(Duration(seconds: 2));
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => Signin(),
                              ),
                            );
                          } else {
                            final Map<String, dynamic> data = jsonDecode(res.body);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: (data['message']!=null)?Text('${data['message']}'):Text('${data['errors']}'),
                                duration: Duration(seconds: 5),
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff22409A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                20.0), // Circular border radius
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'SIGN UP',
                              style: TextStyle(
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'I Already have an Account?',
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
                                builder: (context) => Signin(),
                              ),
                            );
                          },
                          child: Text(
                            "Sign In", // Text displayed on the button
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              color: Color(0xff22409A),
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0xff22409A),
                              // Custom underline color
                              decorationThickness: 2,
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          IsLoading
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
                        children: [
                          CircularProgressIndicator(),
                          Text('Loading...')
                        ],
                      ))),
            ),
          )
              : SizedBox(),
        ],
      ),
    );
  }
}

enum Gender { male, female }
