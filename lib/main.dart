import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tell_pra/bottom_nav_bar.dart';
import 'package:tell_pra/providers.dart';
import 'package:tell_pra/signup_screen/intro.dart';

import 'main_screens/home.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.red,
            useMaterial3: true,
          ),
          home: child,
        );
      },
      child: const MyHomePage(),
    );
  }
}

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key});

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), () async {

      String? token = await getToken();

      if(token == null){
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => Intro(),
          ),
        );
      } else if(token !=null) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => BottomNavBar(),
          ),
        );
      }

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      // ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: Colors.white,
        child: Stack(
          children: [
            Positioned(
              top: 60.h,
              right: -190.w,
              child: Stack(
                children: [
                  Container(
                    height: 460.h,
                    width: 460.w,
                    child: Image.asset('assets/images/el01.png'),
                  ),
                  Positioned(
                    top: 10.h,
                    right: 0.w,
                    child: Container(
                      height: 440.h,
                      width: 440.w,
                      child: Image.asset('assets/images/el00.png'),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0.h,
              left: -33.w,
              child: Stack(
                children: [
                  Container(
                    height: 240.h,
                    width: 240.w,
                    child: Image.asset('assets/images/el10.png'),
                  ),
                  Positioned(
                    top: 25.h,
                    left: -10.w,
                    child: Container(
                      height: 220.h,
                      width: 220.w,
                      child: Image.asset('assets/images/el11.png'),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    height: 180.h,
                    width: 180.w,
                    child: Image.asset('assets/images/tellpra.png'),
                  ),
                  Container(
                    height: 180.h,
                    width: 180.w,
                    child: Image.asset('assets/images/tellpra2.png'),
                  ),
                  Container(
                      height: 100.h,
                      width: 100.w,
                      color: Colors.transparent,
                      child: Center(child: CircularProgressIndicator())),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
