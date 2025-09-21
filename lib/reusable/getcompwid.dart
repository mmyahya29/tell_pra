import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Widget getcompwid(){
//
//   return GestureDetector(
//     onTap: () {
//       setState(() {
//         _isExpanded = !_isExpanded; // Toggle the expansion state
//       });
//     },
//     child: AnimatedContainer(
//       duration: Duration(milliseconds: 300), // Animation duration
//       curve: Curves.easeInOut, // Animation curve
//       width: 300, // Fixed width
//       height: _isExpanded ? 200 : 100, // Change height based on expansion
//       decoration: BoxDecoration(
//         color: _isExpanded ? Colors.blue : Colors.grey, // Change color based on expansion
//         borderRadius: BorderRadius.circular(15), // Rounded corners
//       ),
//       child: Center(
//         child: Text(
//           _isExpanded ? "Tap to Collapse" : "Tap to Expand",
//           style: TextStyle(color: Colors.white, fontSize: 18),
//         ),
//       ),
//     ),
//   );
// }