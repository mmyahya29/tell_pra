import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Widget txtfield(BuildContext context, TextEditingController _controller, String? label, String hint){
  return Container(
    height: 60.h, // Set the height of the container to 200.h
    width: MediaQuery.of(context).size.width - 40.w,
    child: TextFormField(
      controller: _controller,
      style: TextStyle(color: Colors.black),
      maxLines: 1,
      // Allow the TextFormField to have multiple lines
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        // Always keep label on top
        labelStyle: TextStyle(
          color: Color(0xFF434343), // Label color
        ),
        fillColor: const Color(0xFFFFFFFF),
        filled: true,
        contentPadding: EdgeInsets.symmetric(
            vertical: 20.h, horizontal: 16.w),
        // Adjust padding to control the height
        // Default border when not focused
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0.r),
          borderSide: BorderSide(
            color: Color(0xffa5a5a5),
            // Border color when enabled
            width: 2.0.w, // Border width
          ),
        ),
        // Border when the field is focused
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0.r),
          borderSide: BorderSide(
            color: Color(0xffa5a5a5),
            // Border color when focused
            width: 2.0.w,
          ),
        ),
        // Border when there's an error
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0.r),
          borderSide: BorderSide(
            color: Colors.red,
            // Border color when there's an error
            width: 2.0.w,
          ),
        ),
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w300,
          color: Colors.grey,
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '${label} is required'; // Error message when input is empty
        }
        return null; // If the input is valid, return null
      },
    ),
  );
}

Widget txtfield1(BuildContext context, TextEditingController _controller, String? label, String hint){
  return Container(
    height: 150.h, // Set the height of the container to 200.h
    width: MediaQuery.of(context).size.width - 40.w,
    child: TextFormField(
      controller: _controller,
      style: TextStyle(color: Colors.black),
      maxLines: 4,
      // Allow the TextFormField to have multiple lines
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        // Always keep label on top
        labelStyle: TextStyle(
          color: Color(0xFF434343), // Label color
        ),
        fillColor: const Color(0xFFFFFFFF),
        filled: true,
        contentPadding: EdgeInsets.symmetric(
            vertical: 20.h, horizontal: 16.w),
        // Adjust padding to control the height
        // Default border when not focused
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0.r),
          borderSide: BorderSide(
            color: Color(0xffa5a5a5),
            // Border color when enabled
            width: 2.0.w, // Border width
          ),
        ),
        // Border when the field is focused
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0.r),
          borderSide: BorderSide(
            color: Color(0xffa5a5a5),
            // Border color when focused
            width: 2.0.w,
          ),
        ),
        // Border when there's an error
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0.r),
          borderSide: BorderSide(
            color: Colors.red,
            // Border color when there's an error
            width: 2.0.w,
          ),
        ),
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w300,
          color: Colors.grey,
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '${label} is required'; // Error message when input is empty
        }
        return null; // If the input is valid, return null
      },
    ),
  );
}

Widget txtfield2(BuildContext context, TextEditingController _controller, String? label, String hint){
  return Container(
    height: 90.h, // Set the height of the container to 200.h
    width: MediaQuery.of(context).size.width - 40.w,
    child: TextFormField(
      controller: _controller,
      style: TextStyle(color: Colors.black, fontSize: 12.sp),
      maxLines: 3,
      // Allow the TextFormField to have multiple lines
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        // Always keep label on top
        labelStyle: TextStyle(
          color: Color(0xFF434343), // Label color
            fontSize: 12.sp,),
        fillColor: const Color(0xFFFFFFFF),
        filled: true,
        contentPadding: EdgeInsets.symmetric(
            vertical: 20.h, horizontal: 16.w),
        // Adjust padding to control the height
        // Default border when not focused
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.0.r),
          borderSide: BorderSide(
            color: Color(0xffa5a5a5),
            // Border color when enabled
            width: 1.0.w, // Border width
          ),
        ),
        // Border when the field is focused
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0.r),
          borderSide: BorderSide(
            color: Color(0xffa5a5a5),
            // Border color when focused
            width: 2.0.w,
          ),
        ),
        // Border when there's an error
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0.r),
          borderSide: BorderSide(
            color: Colors.red,
            // Border color when there's an error
            width: 2.0.w,
          ),
        ),
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w300,
          color: Colors.grey,
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '${label} is required'; // Error message when input is empty
        }
        return null; // If the input is valid, return null
      },
    ),
  );
}