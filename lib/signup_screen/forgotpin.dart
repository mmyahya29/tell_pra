import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart';
import 'package:tell_pra/data.dart';
import 'package:tell_pra/main.dart';
import 'package:tell_pra/reusable/textfield.dart';

import '../providers.dart';

class Forgotpin extends ConsumerStatefulWidget {
  const Forgotpin({super.key});

  @override
  ConsumerState<Forgotpin> createState() => _ForgotpinState();
}

class _ForgotpinState extends ConsumerState<Forgotpin> {


  TextEditingController _controlleremail = TextEditingController();

  @override
  Widget build(BuildContext context) {

    Response res;

    final IsLoading = ref.watch(signupNotifierProvider.notifier).loading;

    final _formKey = GlobalKey<FormState>();

    if (IsLoading == false) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back), // Back button icon
            onPressed: () {
              Navigator.pop(context); // Navigate back to the previous screen
            },
          ),
        ),
        body: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Padding(
            padding: const EdgeInsets.all(20.0).r,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Forgot Pin',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 44.sp,
                      color: Color(0xff000000),
                    ),
                  ),
                  SizedBox(
                    height: 50.h,
                  ),
                  txtfield(context, _controlleremail, 'Email ID', 'example@example.com'),
                  SizedBox(
                    height: 50.h,
                  ),
                  Container(
                    height: 70.h,
                    width: MediaQuery.of(context).size.width - 40.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: ElevatedButton(
                      onPressed: () async {
                        res= await ref.read(forgotpinNotifierProvider.notifier).forgotpin(
                            user('', _controlleremail.text, '', '', '', ''),
                            ref);
                        if (res.statusCode == 200) {
                          // Show the SnackBar before navigation
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Email Sent'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        } else{
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Couldn\'t Send Email'),
                              duration: Duration(seconds: 2),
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
                            'SEND EMAIL',
                            style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    } else {
      return MyHomePage();
    }
  }
}
