import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tell_pra/dashboardstats_model.dart';
import 'package:tell_pra/getcomplaints_model.dart';
import 'package:tell_pra/main_screens/complaints_screens/complaints.dart';
import 'package:tell_pra/maps.dart';
import 'package:tell_pra/local_model.dart';
import 'package:tell_pra/providers.dart';
import 'package:tell_pra/reusable/attachments.dart';
import 'package:tell_pra/reusable/dashboard_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:tell_pra/reusable/dropdown.dart';
import 'package:tell_pra/reusable/textfield.dart';
import '../../bottom_nav_bar.dart';
import '../../login_model.dart' as login;
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';

import '../../reusable/logoutdialog.dart';

class GetComplaints extends ConsumerStatefulWidget {
  const GetComplaints({super.key});

  // final login.Data? dat;

  @override
  ConsumerState<GetComplaints> createState() => _GetComplaintsState();
}

class _GetComplaintsState extends ConsumerState<GetComplaints> {
  // _GetComplaintsState(this.dat);
  // final login.Data? dat;

  List<TextEditingController> _controllerdesList = []; // Declare the list
  List<TextEditingController> _controllerremList = [];

  String? fileName;
  String? filePath;

  void initState() {
    super.initState();
    deletestatusfilter();
    deletestatusfilter();
  }

  @override
  void dispose() {
    // Dispose of all the controllers when no longer needed to prevent memory leaks
    for (var controller in _controllerdesList) {
      controller.dispose();
    }
    for (var controller in _controllerremList) {
      controller.dispose();
    }
    super.dispose();
  }

  String? selectedresolve;

  List<bool> _isExpandedList = [];
  List<bool> _iscol = [];

  @override
  Widget build(BuildContext context) {
    AsyncValue<ComplaintResponse> getComplaints = ref.watch(getcomplaintProvider);

    List<String> resolve = [
      'bleh',
      'bleh1',
      'bleh2',
      'bleh3',
      'bleh4',
    ];
    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(getcomplaintProvider); // Invalidate to force refresh
        await ref.refresh(getcomplaintProvider);
      },
      child: getComplaints.when(data: (comps) {
        // If the data size has increased, only append new elements as `false`
        if (_isExpandedList.length < comps.data.length) {
          _isExpandedList.addAll(
            List.filled(comps.data.length - _isExpandedList.length, false),
          );
        }
        if (_iscol.length < comps.data.length) {
          _iscol.addAll(
            List.filled(comps.data.length - _iscol.length, false),
          );
        }
        // Initialize controllers if not already created
        if (_controllerdesList.length < comps.data.length) {
          for (int i = _controllerdesList.length; i < comps.data.length; i++) {
            _controllerdesList.add(TextEditingController());
          }
        }
        return Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20).r,
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  Row(
                    children: [
                      Text(
                        'All Complaints(${comps.data.length})',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 20.sp,
                          color: Color(0xff000000),
                        ),
                      ),
                      Expanded(child: SizedBox()),
                      IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.search,
                            color: Colors.black,
                          )),
                      PopupMenuButton<String>(
                        icon:
                            const Icon(Icons.filter_list, color: Colors.black),
                        onSelected: (value) =>
                            handlefilterItemClick(context, value, ref),
                        itemBuilder: (BuildContext context) {
                          return [
                            PopupMenuItem(
                                value: 'Time Range',
                                height: 40.h,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4)
                                      .r,
                                  child: Container(
                                    constraints: BoxConstraints(
                                      minHeight: 40.h,
                                      minWidth:
                                          120.w, // Force the width to be 140.w
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5.r),
                                      border: Border.all(
                                        color: Colors.grey, // Border color
                                        width: 1, // Border width
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Time Range',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                          color: Color(0xff000000),
                                        ),
                                      ),
                                    ),
                                  ),
                                )),
                            PopupMenuItem(
                                value: 'Status',
                                height: 40.h,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4)
                                      .r,
                                  child: Container(
                                    constraints: BoxConstraints(
                                      minHeight: 40.h,
                                      minWidth:
                                          120.w, // Force the width to be 140.w
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5.r),
                                      border: Border.all(
                                        color: Colors.grey, // Border color
                                        width: 1, // Border width
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Status',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                          color: Color(0xff000000),
                                        ),
                                      ),
                                    ),
                                  ),
                                )),
                            PopupMenuItem(
                                value: 'District',
                                height: 40.h,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4)
                                      .r,
                                  child: Container(
                                    constraints: BoxConstraints(
                                      minHeight: 40.h,
                                      minWidth:
                                          120.w, // Force the width to be 140.w
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5.r),
                                      border: Border.all(
                                        color: Colors.grey, // Border color
                                        width: 1, // Border width
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'District',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                          color: Color(0xff000000),
                                        ),
                                      ),
                                    ),
                                  ),
                                )),
                          ];
                        },
                      ),
                    ],
                  ),
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.vertical,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0).r,
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 300),
                            // Animation duration
                            curve: Curves.easeInOut,
                            // Animation curve
                            width: 300,
                            // Fixed width
                            height: _isExpandedList[index]
                                ? (comps.data[index].status.name ==
                                        'Objection')
                                    ? 760
                                    : 345
                                : 200,
                            // Change height based on expansion
                            decoration: BoxDecoration(
                              color: Colors.white,
                              // Change color based on expansion
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Colors.grey, // Border color
                                width: 2, // Border width
                              ), // Rounded corners
                            ),
                            child: Stack(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(20.0).r,
                                  child: Center(
                                    child: _iscol[index]
                                        ? Container(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Complaints details',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w400,
                                                    fontSize: 18.sp,
                                                    color: Color(0xff000000),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
                                                Text(
                                                  'Category:',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w400,
                                                    fontSize: 16.sp,
                                                    color: Color(0xffb1b1b1),
                                                  ),
                                                ),
                                                //originally had category
                                                Text(
                                                  '${subCategoriesMap[comps.data[index].subCategoryId]}',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w500,
                                                    fontSize: 18.sp,
                                                    color: Color(0xff000000),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
                                                Text(
                                                  'Sub-Category:',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w400,
                                                    fontSize: 14.sp,
                                                    color: Color(0xffb1b1b1),
                                                  ),
                                                ),
                                                //originally had sub category
                                                Text(
                                                  '${subCategoriesMap[comps.data[index].subCategoryId]}',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w400,
                                                    fontSize: 14.sp,
                                                    color: Color(0xffff0000),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
                                                Text(
                                                  'Remarks:',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w300,
                                                    fontSize: 14.sp,
                                                    color: Color(0xffb1b1b1),
                                                  ),
                                                ),
                                                Text(
                                                  '${comps.data[index].description}',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w300,
                                                    fontSize: 14.sp,
                                                    color: Color(0xff000000),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 20.h,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    Column(
                                                      children: [
                                                        Text(
                                                          'District: ',
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400,
                                                            fontSize: 14.sp,
                                                            color: Color(
                                                                0xffc3c3c3),
                                                          ),
                                                        ),
                                                        Text(
                                                          ' ${districtMap[comps.data[index].districtId]}',
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400,
                                                            fontSize: 14.sp,
                                                            color: Color(
                                                                0xff000000),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Column(
                                                      children: [
                                                        Text(
                                                          'City: ',
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400,
                                                            fontSize: 14.sp,
                                                            color: Color(
                                                                0xffc3c3c3),
                                                          ),
                                                        ),
                                                        Text(
                                                          ' ${districtMap[comps.data[index].districtId]}',
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400,
                                                            fontSize: 14.sp,
                                                            color: Color(
                                                                0xff000000),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Column(
                                                      children: [
                                                        Text(
                                                          'Address: ',
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400,
                                                            fontSize: 14.sp,
                                                            color: Color(
                                                                0xffc3c3c3),
                                                          ),
                                                        ),
                                                        Text(
                                                          ' ${comps.data[index].address}',
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400,
                                                            fontSize: 14.sp,
                                                            color: Color(
                                                                0xff000000),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
                                                Text(
                                                  'Complainant:',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w300,
                                                    fontSize: 12.sp,
                                                    color: Color(0xffb1b1b1),
                                                  ),
                                                ),
                                                Text(
                                                  'Ali Tahir (35202-8289260-3)',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w300,
                                                    fontSize: 12.sp,
                                                    color: Color(0xff0035ff),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 30.h,
                                                ),
                                                (comps.data[index].status
                                                            .name ==
                                                        'Objection')
                                                    ? Column(
                                                        children: [
                                                          Text(
                                                            'Objection Details',
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize: 18.sp,
                                                              color: Color(
                                                                  0xff000000),
                                                            ),
                                                          ),
                                                          Text(
                                                            'Remarks:',
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w300,
                                                              fontSize: 14.sp,
                                                              color: Color(
                                                                  0xffb1b1b1),
                                                            ),
                                                          ),
                                                          Text(
                                                            'The picture provided is invisible, provide new picture',
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w300,
                                                              fontSize: 14.sp,
                                                              color: Color(
                                                                  0xff000000),
                                                            ),
                                                          ),
                                                          Text(
                                                            'Date: ${comps.data[index].createdAt}',
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w300,
                                                              fontSize: 12.sp,
                                                              color: Color(
                                                                  0xff0032ff),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 10.h,
                                                          ),
                                                          Text(
                                                            'Comments',
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize: 18.sp,
                                                              color: Color(
                                                                  0xff000000),
                                                            ),
                                                          ),
                                                          txtfield2(
                                                              context,
                                                              _controllerdesList[
                                                                  index],
                                                              null,
                                                              'Description...'),
                                                          SizedBox(
                                                            height: 10.h,
                                                          ),
                                                          Text(
                                                            'Choose Actions',
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize: 18.sp,
                                                              color: Color(
                                                                  0xff000000),
                                                            ),
                                                          ),
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              dropdownres(
                                                                  context,
                                                                  resolve,
                                                                  selectedresolve,
                                                                  'Reslove',
                                                                  (String?
                                                                      newValue) {
                                                                setState(() {
                                                                  selectedresolve =
                                                                      newValue;
                                                                });
                                                              }),
                                                              InkWell(
                                                                onTap: () {
                                                                  _pickDocument();
                                                                },
                                                                child: attachmentwid2(
                                                                    fileName),
                                                              ),
                                                              Container(
                                                                height: 40.h,
                                                                width: 100.w,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                          5.r),
                                                                  border:
                                                                      Border
                                                                          .all(
                                                                    color: Colors
                                                                        .grey,
                                                                    // Border color
                                                                    width:
                                                                        1, // Border width
                                                                  ),
                                                                ),
                                                                child: Center(
                                                                  child: Text(
                                                                    'Browse',
                                                                    style:
                                                                        TextStyle(
                                                                      fontWeight:
                                                                          FontWeight.w500,
                                                                      fontSize:
                                                                          16.sp,
                                                                      color: Color(
                                                                          0xff004ff4),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            height: 10.h,
                                                          ),
                                                          txtfield2(
                                                              context,
                                                              _controllerremList[
                                                                  index],
                                                              null,
                                                              'Remarks...'),
                                                          SizedBox(
                                                            height: 20.h,
                                                          ),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                        .fromLTRB(
                                                                        190,
                                                                        0,
                                                                        10,
                                                                        0)
                                                                    .r,
                                                            child: Container(
                                                              height: 40.h,
                                                              width: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .width -
                                                                  40.w,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5.r),
                                                              ),
                                                              child:
                                                                  ElevatedButton(
                                                                onPressed:
                                                                    () {},
                                                                style: ElevatedButton
                                                                    .styleFrom(
                                                                  backgroundColor:
                                                                      Color(
                                                                          0xff22409A),
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            5.0), // Circular border radius
                                                                  ),
                                                                ),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Text(
                                                                      'SUBMIT',
                                                                      style: TextStyle(
                                                                          fontSize:
                                                                              18.sp,
                                                                          fontWeight: FontWeight.w600,
                                                                          color: Colors.white),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    : SizedBox(
                                                        height: 10.h,
                                                      ),
                                              ],
                                            ),
                                          )
                                        : Container(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                //originally had category
                                                Text(
                                                  '${subCategoriesMap[comps.data[index].subCategoryId]}',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w500,
                                                    fontSize: 18.sp,
                                                    color: Color(0xff000000),
                                                  ),
                                                ),
                                                //originally had sub category
                                                Text(
                                                  '${subCategoriesMap[comps.data[index].subCategoryId]}',
                                                  style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w400,
                                                    fontSize: 14.sp,
                                                    color: Color(0xffff0000),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 20.h,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'District: ',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 16.sp,
                                                        color:
                                                            Color(0xff000000),
                                                      ),
                                                    ),
                                                    Text(
                                                      ' ${districtMap[comps.data[index].districtId]}',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 16.sp,
                                                        color:
                                                            Color(0xffbababa),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'City: ',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 16.sp,
                                                        color:
                                                            Color(0xff000000),
                                                      ),
                                                    ),
                                                    //originally had city
                                                    Text(
                                                      ' ${districtMap[comps.data[index].districtId]}',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 16.sp,
                                                        color:
                                                            Color(0xffbababa),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                  ),
                                ),
                                Positioned(
                                  top: _isExpandedList[index] ? 40 : 20,
                                  right: -10.w,
                                  child: Container(
                                    height: 300.h,
                                    width: 200.w,
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 30.h,
                                          width: 150.h,
                                          decoration: BoxDecoration(
                                            color: Color(0xffECA757),
                                            borderRadius:
                                                BorderRadius.circular(20.r),
                                          ),
                                          child: Center(
                                            child: Text(
                                              '${comps.data[index].status.name}',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14.sp,
                                                color: Color(0xffffffff),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'Launched on: ${comps.data[index].createdAt}',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 10.sp,
                                            color: Color(0xffc8c8c8),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10.h,
                                        ),
                                        attachmentwid(null),
                                        SizedBox(
                                          height: 10.h,
                                        ),
                                        _isExpandedList[index]
                                            ? InkWell(
                                          onTap: () async{
                                            setState(() {
                                              _isExpandedList[index] = false; // Toggle the expansion state for the tapped item
                                              _iscol[index]=false;
                                            });
                                          },
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Show less ',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 12.sp,
                                                        color:
                                                            Color(0xff004aff),
                                                      ),
                                                    ),
                                                    Icon(
                                                      Icons
                                                          .arrow_back_rounded,
                                                      color: Color(0xff004aff),
                                                      size: 20.r,
                                                    )
                                                  ],
                                                ),
                                            )
                                            : InkWell(
                                          onTap: () async{
                                            setState(() {
                                              _isExpandedList[index] = true; // Toggle the expansion state for the tapped item
                                            });
                                            await Future.delayed(Duration(milliseconds: 300));
                                            setState(() {
                                              _iscol[index]=true; // Toggle the expansion state for the tapped item
                                            });
                                          },
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Read more ',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 12.sp,
                                                        color:
                                                            Color(0xff004aff),
                                                      ),
                                                    ),
                                                    Icon(
                                                      Icons
                                                          .arrow_forward_rounded,
                                                      color: Color(0xff004aff),
                                                      size: 20.r,
                                                    )
                                                  ],
                                                ),
                                            )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      itemCount: comps.data
                          .length, // Use the length of the list to determine item count
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 60).r,
                    child: Container(
                      height: 60.h,
                      width: MediaQuery.of(context).size.width - 40.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Complaints()),
                          );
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
        );
      }, loading: () {
        return Container(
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
        );
      }, error: (e, stack) {
        print(e);
        return Center(child: Text('Error: $e'));
      }),
    );
  }

  void handlefilterItemClick(
      BuildContext context, String value, WidgetRef ref) {
    // Handle the click events for each menu item
    switch (value) {
      case 'Status':
        _showstatusPopupMenu(context);
        break;
      case 'District':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("District clicked")),
        );
        break;
    }
  }

  void _showstatusPopupMenu(BuildContext context) async {
    final subSelectedValue = await showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(100, 100, 0, 0),
      items: [
        PopupMenuItem(
            value: 'Pending',
            height: 40.h,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4).r,
              child: Container(
                constraints: BoxConstraints(
                  minHeight: 40.h,
                  minWidth: 120.w, // Force the width to be 140.w
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.r),
                  border: Border.all(
                    color: Colors.grey, // Border color
                    width: 1, // Border width
                  ),
                ),
                child: Center(
                  child: Text(
                    'Pending',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      color: Color(0xff000000),
                    ),
                  ),
                ),
              ),
            )),
        PopupMenuItem(
            value: 'Objected',
            height: 40.h,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4).r,
              child: Container(
                constraints: BoxConstraints(
                  minHeight: 40.h,
                  minWidth: 120.w, // Force the width to be 140.w
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.r),
                  border: Border.all(
                    color: Colors.grey, // Border color
                    width: 1, // Border width
                  ),
                ),
                child: Center(
                  child: Text(
                    'Objected',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      color: Color(0xff000000),
                    ),
                  ),
                ),
              ),
            )),
        PopupMenuItem(
            value: 'Resolved',
            height: 40.h,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4).r,
              child: Container(
                constraints: BoxConstraints(
                  minHeight: 40.h,
                  minWidth: 120.w, // Force the width to be 140.w
                ),
                decoration: BoxDecoration(
                  color: Color(0xff3351ff),
                  borderRadius: BorderRadius.circular(5.r),
                ),
                child: Center(
                  child: Text(
                    'Resolved',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      color: Color(0xffffffff),
                    ),
                  ),
                ),
              ),
            )),
        PopupMenuItem(
            value: 'Rejected',
            height: 40.h,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4).r,
              child: Container(
                constraints: BoxConstraints(
                  minHeight: 40.h,
                  minWidth: 120.w, // Force the width to be 140.w
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.r),
                  border: Border.all(
                    color: Colors.grey, // Border color
                    width: 1, // Border width
                  ),
                ),
                child: Center(
                  child: Text(
                    'Rejected',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      color: Color(0xff000000),
                    ),
                  ),
                ),
              ),
            )),
      ],
    );

    // Handle the selected value from the sub popup menu
    if (subSelectedValue == 'Pending') {
      savestatusfilter('207');
      ref.refresh(getcomplaintProvider);
    } else if (subSelectedValue == 'Objected') {
      savestatusfilter('214');
      ref.refresh(getcomplaintProvider);
    } else if (subSelectedValue == 'Resolved') {
      savestatusfilter('209');
      ref.refresh(getcomplaintProvider);
    } else if (subSelectedValue == 'Rejected') {
      savestatusfilter('210');
      ref.refresh(getcomplaintProvider);
    }
  }

  Future<void> _pickDocument() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'txt', 'xls', 'xlsx'],
    );

    if (result != null) {
      // If a document is picked
      PlatformFile file = result.files.first;

      setState(() {
        // Update the respective file name and path based on the fileIndex
        fileName = file.name;
        filePath = file.path;
      });

      print("File Name: ${file.name}");
      print("File Size: ${file.size} bytes");
      print("File Path: ${file.path}");
    } else {
      // User canceled the picker
      setState(() {
        fileName = null;
        filePath = null;
      });
    }
  }
}
