import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tell_pra/dashboardstats_model.dart';
import 'package:tell_pra/local_model.dart';
import 'package:tell_pra/main_screens/complaints_screens/complaints2.dart';
import 'package:tell_pra/providers.dart';
import 'package:tell_pra/reusable/dashboard_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:tell_pra/reusable/dropdown.dart';
import 'package:tell_pra/reusable/textfield.dart';
import '../../login_model.dart' as login;
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class Complaints extends ConsumerStatefulWidget {
  const Complaints({super.key});


  @override
  ConsumerState<Complaints> createState() => _ComplaintsState();
}

class _ComplaintsState extends ConsumerState<Complaints> {


  TextEditingController _controllerbusinessname = TextEditingController();
  TextEditingController _controllerpntn = TextEditingController();
  TextEditingController _controllerpinlocation = TextEditingController();
  TextEditingController _controlleraddresses = TextEditingController();

  Category? selectedcategory;
  SubCategory? selectedsubcategory;
  District? selecteddistrict;

  @override
  Widget build(BuildContext context) {



    final local = ref.watch(localProvider);

    return local.when(data: (local) {

      List<Category> category = local.data.categories;
      List<SubCategory> subcategory = local.data.subCategories;
      List<District> district = local.data.districts;

    return Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(70.r),
                topRight: Radius.circular(70.r))),
        child: Padding(
          padding: const EdgeInsets.all(20.0).r,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.arrow_back_ios_rounded,
                      color: Colors.black,
                    )),
                Text(
                  '  Complaint Type',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                    color: Color(0xff000000),
                  ),
                ),
                SizedBox(height: 20.h,),
                dropdown(context, category, selectedcategory, 'Category', (Category? newValue) {setState(() {selectedcategory = newValue;});}),
                SizedBox(height: 10.h,),
                dropdownsub(context, subcategory, selectedsubcategory, 'Sub Category', (SubCategory? newValue) {setState(() {selectedsubcategory = newValue;});}),
                SizedBox(height: 20.h,),
                Text(
                  '  Complaint Details',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                    color: Color(0xff000000),
                  ),
                ),
                SizedBox(height: 20.h,),
                txtfield(context, _controllerbusinessname, null, 'Business Name'),
                SizedBox(height: 10.h,),
                txtfield(context, _controllerpntn, null, 'PNTN'),
                SizedBox(height: 10.h,),
                dropdowndis(context, district, selecteddistrict, 'District', (District? newValue) {setState(() {selecteddistrict = newValue;});}),
                // SizedBox(height: 10.h,),
                // dropdown(context, city, selectedcity, 'City', (String? newValue) {setState(() {selectedcity = newValue;});}),
                SizedBox(height: 10.h,),
                txtfield(context, _controllerpinlocation, null, 'Pin Location'),
                SizedBox(height: 10.h,),
                txtfield(context, _controlleraddresses, null, 'Addresses'),
                SizedBox(height: 20.h,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 100.0).r,
                  child: Container(
                    height: 60.h,
                    width: MediaQuery
                        .of(context)
                        .size
                        .width - 40.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => Complaints2(selectedcategory, selectedsubcategory, _controllerbusinessname.text, _controllerpntn.text, selecteddistrict, _controlleraddresses.text),
                          ),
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
                            'NEXT',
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
        color: Color(0x548F8F8F),
        child: Center(
          child: Container(
              height: 200.h,
              width: 200.w,
              decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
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
    });
  }

}