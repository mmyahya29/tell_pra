import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tell_pra/dashboardstats_model.dart';
import 'package:tell_pra/local_model.dart';
import 'package:tell_pra/providers.dart';
import 'package:tell_pra/reusable/attachments.dart';
import 'package:tell_pra/reusable/dashboard_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:tell_pra/reusable/dropdown.dart';
import 'package:tell_pra/reusable/textfield.dart';
import '../../login_model.dart' as login;
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as path;

class Complaints2 extends ConsumerStatefulWidget {
  const Complaints2(this.cat, this.subcat, this.bussinessname, this.pntn,
      this.district, this.address,
      {super.key});

  final Category? cat;
  final SubCategory? subcat;
  final String bussinessname;
  final String pntn;
  final District? district;
  final String address;

  @override
  ConsumerState<Complaints2> createState() =>
      _Complaints2State(cat, subcat, bussinessname, pntn, district, address);
}

class _Complaints2State extends ConsumerState<Complaints2> {
  _Complaints2State(this.cat, this.subcat, this.bussinessname, this.pntn,
      this.district, this.address);

  final Category? cat;
  final SubCategory? subcat;
  final String bussinessname;
  final String pntn;
  final District? district;
  final String address;

  String? file1Name;
  String? file1Path;
  File? file1;

  String? file2Name;
  String? file2Path;
  File? file2;

  String? file3Name;
  String? file3Path;
  File? file3;

  File? _image; // Variable to hold the captured image
  final ImagePicker _picker = ImagePicker(); // Initialize ImagePicker

  TextEditingController _controllerdes = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(regComloadingProvider);
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20).r,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: Colors.black,
                      )),
                  InkWell(
                    onTap: _captureImage,
                    child: Container(
                      height: 200.h,
                      width: MediaQuery.of(context).size.width,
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
                          child: _image == null
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                        height: 80.h,
                                        width: 80.w,
                                        child: Image.asset(
                                            'assets/images/cameraicon.png')),
                                    Text(
                                      'Take a Picture',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 16.sp,
                                        color: Color(0xff000000),
                                      ),
                                    ),
                                  ],
                                )
                              : Image.file(
                                  _image!,
                                  height: 300,
                                  width: 300,
                                ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  txtfield1(context, _controllerdes, null, 'Description...'),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    'Attachments',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      color: Color(0xff000000),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                          onTap: () {
                            _pickDocument(1);
                            file1 = File('$file1Path/$file1Name');
                          },
                          child: attachmentwid(file1Name)),
                      InkWell(
                          onTap: () {
                            _pickDocument(2);
                            file2 = File('$file2Path/$file2Name');
                          },
                          child: attachmentwid(file2Name)),
                      InkWell(
                          onTap: () {
                            _pickDocument(3);
                            file3 = File('$file3Path/$file3Name');
                          },
                          child: attachmentwid(file3Name)),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 100.0).r,
                    child: Container(
                      height: 60.h,
                      width: MediaQuery.of(context).size.width - 40.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          ref
                              .read(regComloadingProvider.notifier)
                              .startLoading();
                          // Get the full file path
                          String? filePath = _image?.path;

                          // Get the file name from the path
                          String? fileName = path.basename(filePath!);
                          print(fileName);
                          print(file1Path);
                          print(file2Path);
                          print(file3Path);
                          List<String?> filePaths = [
                            // filePath,
                            file1Path,
                            file2Path,
                            file3Path,
                          ];
                          List<String?> fileNames = [
                            // fileName,
                            file1Name,
                            file2Name,
                            file3Name,
                          ];

                          ref
                              .read(registercomplaintNotifierProvider.notifier)
                              .registerComplaint(
                                  subcat!,
                                  bussinessname,
                                  pntn,
                                  district!,
                                  address,
                                  _controllerdes.text,
                                  filePaths,
                                  fileNames);
                          ref
                              .read(regComloadingProvider.notifier)
                              .stopLoading();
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
                              'SUBMIT',
                              style: TextStyle(
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          isLoading
              ? Container(
            height: MediaQuery.of(context).size.height,
                child: Center(
                  child: Container(
                      height: 200.h,
                      width: 200.w,
                      decoration: BoxDecoration(
                          color: Color(0x5E000000),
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

  // Method to capture image from the camera
  Future<void> _captureImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.camera, // Open the camera
      );

      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path); // Save the captured image to a File
        });
      }
    } catch (e) {
      print("Error occurred while picking image: $e");
    }
  }

  // Function to open file picker and choose a document
  Future<void> _pickDocument(int fileIndex) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'txt', 'xls', 'xlsx'],
    );

    if (result != null) {
      // If a document is picked
      PlatformFile file = result.files.first;

      setState(() {
        // Update the respective file name and path based on the fileIndex
        if (fileIndex == 1) {
          file1Name = file.name;
          file1Path = file.path;
        } else if (fileIndex == 2) {
          file2Name = file.name;
          file2Path = file.path;
        } else if (fileIndex == 3) {
          file3Name = file.name;
          file3Path = file.path;
        }
      });

      print("File Name: ${file.name}");
      print("File Size: ${file.size} bytes");
      print("File Path: ${file.path}");
    } else {
      // User canceled the picker
      setState(() {
        if (fileIndex == 1) {
          file1Name = null;
          file1Path = null;
        } else if (fileIndex == 2) {
          file2Name = null;
          file2Path = null;
        } else if (fileIndex == 3) {
          file3Name = null;
          file3Path = null;
        }
      });
    }
  }
}
