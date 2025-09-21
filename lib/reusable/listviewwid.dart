import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tell_pra/getcomplaints_model.dart';
import 'package:tell_pra/reusable/textfield.dart';

import '../maps.dart';
import 'dropdown.dart';

// Widget listviewwid(BuildContext context ,bool _isExpanded, ComplaintData data, TextEditingController descontroller){
//   return AnimatedContainer(
//     duration: Duration(milliseconds: 300),
//     // Animation duration
//     curve: Curves.easeInOut,
//     // Animation curve
//     width: 300,
//     // Fixed width
//     height: _isExpanded ? (data.status.name=='Objection')?760:345 : 200,
//     // Change height based on expansion
//     decoration: BoxDecoration(
//       color: Colors.white,
//       // Change color based on expansion
//       borderRadius: BorderRadius.circular(15),
//       border: Border.all(
//         color: Colors.grey, // Border color
//         width: 2, // Border width
//       ), // Rounded corners
//     ),
//     child: Stack(
//       children: [
//         Padding(
//           padding: const EdgeInsets.all(20.0).r,
//           child: _isExpanded
//               ? Container(
//             child: Column(
//               crossAxisAlignment:
//               CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Complaints details',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 18.sp,
//                     color: Color(0xff000000),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 10.h,
//                 ),
//                 Text(
//                   'Category:',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 16.sp,
//                     color: Color(0xffb1b1b1),
//                   ),
//                 ),
//                 //originally had category
//                 Text(
//                   '${subCategoriesMap[data.subCategoryId]}',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w500,
//                     fontSize: 18.sp,
//                     color: Color(0xff000000),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 10.h,
//                 ),
//                 Text(
//                   'Sub-Category:',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 14.sp,
//                     color: Color(0xffb1b1b1),
//                   ),
//                 ),
//                 //originally had sub category
//                 Text(
//                   '${subCategoriesMap[data.subCategoryId]}',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 14.sp,
//                     color: Color(0xffff0000),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 10.h,
//                 ),
//                 Text(
//                   'Remarks:',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 14.sp,
//                     color: Color(0xffb1b1b1),
//                   ),
//                 ),
//                 Text(
//                   '${data.description}',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 14.sp,
//                     color: Color(0xff000000),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 20.h,
//                 ),
//                 Row(
//                   mainAxisAlignment:
//                   MainAxisAlignment
//                       .spaceEvenly,
//                   children: [
//                     Column(
//                       children: [
//                         Text(
//                           'District: ',
//                           style: TextStyle(
//                             fontWeight:
//                             FontWeight.w400,
//                             fontSize: 14.sp,
//                             color:
//                             Color(0xffc3c3c3),
//                           ),
//                         ),
//                         Text(
//                           ' ${districtMap[data.districtId]}',
//                           style: TextStyle(
//                             fontWeight:
//                             FontWeight.w400,
//                             fontSize: 14.sp,
//                             color:
//                             Color(0xff000000),
//                           ),
//                         ),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         Text(
//                           'City: ',
//                           style: TextStyle(
//                             fontWeight:
//                             FontWeight.w400,
//                             fontSize: 14.sp,
//                             color:
//                             Color(0xffc3c3c3),
//                           ),
//                         ),
//                         Text(
//                           ' ${districtMap[data.districtId]}',
//                           style: TextStyle(
//                             fontWeight:
//                             FontWeight.w400,
//                             fontSize: 14.sp,
//                             color:
//                             Color(0xff000000),
//                           ),
//                         ),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         Text(
//                           'Address: ',
//                           style: TextStyle(
//                             fontWeight:
//                             FontWeight.w400,
//                             fontSize: 14.sp,
//                             color:
//                             Color(0xffc3c3c3),
//                           ),
//                         ),
//                         Text(
//                           ' ${data.address}',
//                           style: TextStyle(
//                             fontWeight:
//                             FontWeight.w400,
//                             fontSize: 14.sp,
//                             color:
//                             Color(0xff000000),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: 10.h,
//                 ),
//                 Text(
//                   'Complainant:',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12.sp,
//                     color: Color(0xffb1b1b1),
//                   ),
//                 ),
//                 Text(
//                   'Ali Tahir (35202-8289260-3)',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12.sp,
//                     color: Color(0xff0035ff),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 30.h,
//                 ),
//                 (data.status.name ==
//                     'Objection')
//                     ? Column(
//                   children: [
//                     Text(
//                       'Objection Details',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w500,
//                         fontSize: 18.sp,
//                         color: Color(
//                             0xff000000),
//                       ),
//                     ),
//                     Text(
//                       'Remarks:',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w300,
//                         fontSize: 14.sp,
//                         color: Color(
//                             0xffb1b1b1),
//                       ),
//                     ),
//                     Text(
//                       'The picture provided is invisible, provide new picture',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w300,
//                         fontSize: 14.sp,
//                         color: Color(
//                             0xff000000),
//                       ),
//                     ),
//                     Text(
//                       'Date: ${data.createdAt}',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w300,
//                         fontSize: 12.sp,
//                         color: Color(
//                             0xff0032ff),
//                       ),
//                     ),
//                     SizedBox(
//                       height: 10.h,
//                     ),
//                     Text(
//                       'Comments',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w500,
//                         fontSize: 18.sp,
//                         color: Color(
//                             0xff000000),
//                       ),
//                     ),
//                     txtfield2(
//                         context,
//                         descontroller,
//                         null,
//                         'Description...'),
//                     SizedBox(
//                       height: 10.h,
//                     ),
//                     Text(
//                       'Choose Actions',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w500,
//                         fontSize: 18.sp,
//                         color: Color(
//                             0xff000000),
//                       ),
//                     ),
//                     Row(
//                       mainAxisAlignment:
//                       MainAxisAlignment
//                           .spaceBetween,
//                       children: [
//                         dropdownres(
//                             context,
//                             resolve,
//                             selectedresolve,
//                             'Reslove',
//                                 (String?
//                             newValue) {
//                               setState(() {
//                                 selectedresolve =
//                                     newValue;
//                               });
//                             }),
//                         attachmentwid2(
//                             null),
//                         Container(
//                           height: 40.h,
//                           width: 100.w,
//                           decoration:
//                           BoxDecoration(
//                             borderRadius:
//                             BorderRadius
//                                 .circular(
//                                 5.r),
//                             border:
//                             Border.all(
//                               color: Colors
//                                   .grey,
//                               // Border color
//                               width:
//                               1, // Border width
//                             ),
//                           ),
//                           child: Center(
//                             child: Text(
//                               'Browse',
//                               style:
//                               TextStyle(
//                                 fontWeight:
//                                 FontWeight
//                                     .w500,
//                                 fontSize:
//                                 16.sp,
//                                 color: Color(
//                                     0xff004ff4),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: 10.h,
//                     ),
//                     txtfield2(
//                         context,
//                         _controllerremList[
//                         index],
//                         null,
//                         'Remarks...'),
//                     SizedBox(
//                       height: 20.h,
//                     ),
//                     Padding(
//                       padding:
//                       const EdgeInsets
//                           .fromLTRB(
//                           190,
//                           0,
//                           10,
//                           0)
//                           .r,
//                       child: Container(
//                         height: 40.h,
//                         width: MediaQuery.of(
//                             context)
//                             .size
//                             .width -
//                             40.w,
//                         decoration:
//                         BoxDecoration(
//                           borderRadius:
//                           BorderRadius
//                               .circular(
//                               5.r),
//                         ),
//                         child:
//                         ElevatedButton(
//                           onPressed: () {},
//                           style:
//                           ElevatedButton
//                               .styleFrom(
//                             backgroundColor:
//                             Color(
//                                 0xff22409A),
//                             shape:
//                             RoundedRectangleBorder(
//                               borderRadius:
//                               BorderRadius
//                                   .circular(
//                                   5.0), // Circular border radius
//                             ),
//                           ),
//                           child: Row(
//                             mainAxisAlignment:
//                             MainAxisAlignment
//                                 .center,
//                             crossAxisAlignment:
//                             CrossAxisAlignment
//                                 .center,
//                             children: [
//                               Text(
//                                 'SUBMIT',
//                                 style: TextStyle(
//                                     fontSize: 18
//                                         .sp,
//                                     fontWeight:
//                                     FontWeight
//                                         .w600,
//                                     color: Colors
//                                         .white),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 )
//                     : SizedBox(
//                   height: 10.h,
//                 ),
//               ],
//             ),
//           )
//               : Container(
//             child: Column(
//               crossAxisAlignment:
//               CrossAxisAlignment.start,
//               children: [
//                 //originally had category
//                 Text(
//                   '${subCategoriesMap[comps.data[index].subCategoryId]}',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w500,
//                     fontSize: 18.sp,
//                     color: Color(0xff000000),
//                   ),
//                 ),
//                 //originally had sub category
//                 Text(
//                   '${subCategoriesMap[comps.data[index].subCategoryId]}',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 14.sp,
//                     color: Color(0xffff0000),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 20.h,
//                 ),
//                 Row(
//                   mainAxisAlignment:
//                   MainAxisAlignment.start,
//                   children: [
//                     Text(
//                       'District: ',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w500,
//                         fontSize: 16.sp,
//                         color: Color(0xff000000),
//                       ),
//                     ),
//                     Text(
//                       ' ${districtMap[comps.data[index].districtId]}',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w400,
//                         fontSize: 16.sp,
//                         color: Color(0xffbababa),
//                       ),
//                     ),
//                   ],
//                 ),
//                 Row(
//                   mainAxisAlignment:
//                   MainAxisAlignment.start,
//                   children: [
//                     Text(
//                       'City: ',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w500,
//                         fontSize: 16.sp,
//                         color: Color(0xff000000),
//                       ),
//                     ),
//                     //originally had city
//                     Text(
//                       ' ${districtMap[comps.data[index].districtId]}',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w400,
//                         fontSize: 16.sp,
//                         color: Color(0xffbababa),
//                       ),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ),
//         Positioned(
//           top: _isExpandedList[index] ? 40 : 20,
//           right: -10.w,
//           child: Container(
//             height: 300.h,
//             width: 200.w,
//             child: Column(
//               children: [
//                 Container(
//                   height: 30.h,
//                   width: 150.h,
//                   decoration: BoxDecoration(
//                     color: Color(0xffECA757),
//                     borderRadius:
//                     BorderRadius.circular(20.r),
//                   ),
//                   child: Center(
//                     child: Text(
//                       '${comps.data[index].status.name}',
//                       style: TextStyle(
//                         fontWeight: FontWeight.w500,
//                         fontSize: 14.sp,
//                         color: Color(0xffffffff),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Text(
//                   'Launched on: ${comps.data[index].createdAt}',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 10.sp,
//                     color: Color(0xffc8c8c8),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 10.h,
//                 ),
//                 attachmentwid(null),
//                 SizedBox(
//                   height: 10.h,
//                 ),
//                 _isExpandedList[index]
//                     ? SizedBox(height: 10.h)
//                     : Row(
//                   mainAxisAlignment:
//                   MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       'Read more ',
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w400,
//                         fontSize: 12.sp,
//                         color: Color(0xff004aff),
//                       ),
//                     ),
//                     Icon(
//                       Icons.arrow_forward_rounded,
//                       color: Color(0xff004aff),
//                       size: 20.r,
//                     )
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }