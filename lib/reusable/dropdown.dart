import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tell_pra/local_model.dart';

Widget dropdown(BuildContext context, List<Category> items, Category? selectedItem, String label, Function(Category?) updateState){
  return Container(
    height: 60.h,
    width: MediaQuery
        .of(context)
        .size
        .width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15.r),
      border: Border.all(
        color: Colors.grey, // Border color
        width: 2, // Border width
      ),
    ),
    child: DropdownButton<Category>(
      value: selectedItem,
      // Hint when no item is selected
      hint: Text(label),
      // Items in the dropdown
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0).r,
      items: items.map((Category item) {
        return DropdownMenuItem<Category>(
          value: item,
          child: Text(item.name),
        );
      }).toList(),
      // What happens when an item is selected
      onChanged: (Category? newValue) {
        // setState(() {
        //   selectedItem = newValue;
          updateState(newValue);
        // });
      },
      style: TextStyle(color: Colors. black, fontSize: 18.sp),
      underline: SizedBox(),
      icon: Expanded(
        child: Container(
          child: Row(
            children: [
              Expanded(child: SizedBox()),
              Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget dropdownsub(BuildContext context, List<SubCategory> items, SubCategory? selectedItem, String label, Function(SubCategory?) updateState){
  return Container(
    height: 60.h,
    width: MediaQuery
        .of(context)
        .size
        .width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15.r),
      border: Border.all(
        color: Colors.grey, // Border color
        width: 2, // Border width
      ),
    ),
    child: DropdownButton<SubCategory>(
      value: selectedItem,
      // Hint when no item is selected
      hint: Text(label),
      // Items in the dropdown
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0).r,
      items: items.map((SubCategory item) {
        return DropdownMenuItem<SubCategory>(
          value: item,
          child: Text(item.name),
        );
      }).toList(),
      // What happens when an item is selected
      onChanged: (SubCategory? newValue) {
        // setState(() {
        //   selectedItem = newValue;
        updateState(newValue);
        // });
      },
      style: TextStyle(color: Colors. black, fontSize: 18.sp),
      underline: SizedBox(),
      icon: Expanded(
        child: Container(
          child: Row(
            children: [
              Expanded(child: SizedBox()),
              Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget dropdowndis(BuildContext context, List<District> items, District? selectedItem, String label, Function(District?) updateState){
  return Container(
    height: 60.h,
    width: MediaQuery
        .of(context)
        .size
        .width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15.r),
      border: Border.all(
        color: Colors.grey, // Border color
        width: 2, // Border width
      ),
    ),
    child: DropdownButton<District>(
      value: selectedItem,
      // Hint when no item is selected
      hint: Text(label),
      // Items in the dropdown
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0).r,
      items: items.map((District item) {
        return DropdownMenuItem<District>(
          value: item,
          child: Text(item.name),
        );
      }).toList(),
      // What happens when an item is selected
      onChanged: (District? newValue) {
        // setState(() {
        //   selectedItem = newValue;
        updateState(newValue);
        // });
      },
      style: TextStyle(color: Colors. black, fontSize: 18.sp),
      underline: SizedBox(),
      icon: Expanded(
        child: Container(
          child: Row(
            children: [
              Expanded(child: SizedBox()),
              Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget dropdownres(BuildContext context, List<String> items, String? selectedItem, String label, Function(String?) updateState){
  return Container(
    height: 40.h,
    width: 100.w,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(5.r),
      border: Border.all(
        color: Colors.grey, // Border color
        width: 1, // Border width
      ),
    ),
    child: DropdownButton<String>(
      value: selectedItem,
      // Hint when no item is selected
      hint: Text(label),
      // Items in the dropdown
      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 0).r,
      items: items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      // What happens when an item is selected
      onChanged: (String? newValue) {
        // setState(() {
        //   selectedItem = newValue;
        updateState(newValue);
        // });
      },
      style: TextStyle(color: Colors. black, fontSize: 18.sp),
      underline: SizedBox(),
      icon: Expanded(
        child: Container(
          child: Row(
            children: [
              Expanded(child: SizedBox()),
              Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
    ),
  );
}