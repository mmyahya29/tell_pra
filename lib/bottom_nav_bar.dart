import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:tell_pra/main_screens/complaints_screens/getcomplaints.dart';
import 'package:tell_pra/main_screens/home.dart';
import 'package:tell_pra/providers.dart';
import 'package:tell_pra/reusable/logoutdialog.dart';
import 'login_model.dart';
import 'main_screens/complaints_screens/complaints.dart';


class BottomNavBar extends ConsumerStatefulWidget {
  const BottomNavBar({super.key});
  //
  // final Data? dat;

  @override
  ConsumerState<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends ConsumerState<BottomNavBar> {
  // _BottomNavBarState(this.dat);
  // final Data? dat;

  String? name;
  String? email;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final PersistentTabController p_controller =
      PersistentTabController(initialIndex: 0);

  final PanelController _panelController =
      PanelController(); // Controller for the sliding panel

  List<Widget> _screens() {
    return [
      Home(p_controller),
      // Complaints(dat: dat),
      GetComplaints(),
      Container()
    ];
  }

  List<PersistentBottomNavBarItem> _navBarItems() {
    return [
      PersistentBottomNavBarItem(
        icon: Icon(Icons.home_outlined, size: 35.r),
        title: "Home",
        activeColorPrimary: Colors.blue,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(Icons.description_outlined, size: 35.r),
        title: "Complaints",
        activeColorPrimary: Colors.blue,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(Icons.settings_outlined, size: 40.r, ),
        title: "Settings",
        activeColorPrimary: Colors.blue,
        inactiveColorPrimary: Colors.grey,
      ),

    ];
  }

  @override
  Widget build(BuildContext context) {
    setuser();
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // The gradient background container
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xff22409A),
                    Color(0xff4474f8),
                    Color(0xff6A8FFF),
                    Color(0xff6A8FFF),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 70.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0).r,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.menu, color: Colors.white, size: 40.r),
                        ),
                        Container(
                          height: 80.h,
                          width: 160.w,
                          child: Image.asset('assets/images/tellpra3.png'),
                        ),
                        Expanded(child: SizedBox()),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.notifications, color: Colors.white, size: 40.r),
                        ),
                        Center(
                          child: PopupMenuButton<String>(
                            icon: const Icon(Icons.account_circle, size: 40.0, color: Colors.white),
                            onSelected: (value) => handleMenuItemClick(context, value, ref),
                            itemBuilder: (BuildContext context) {
                              return [
                                PopupMenuItem(
                                  value: 'null',
                                  height: 20.h,
                                  child: Column(
                                    children: [
                                    Text(
                                    '${name}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 22.sp,
                                      color: Color(0xff000000),
                                    ),
                                  ),
                                      Text(
                                        '${email}',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                          color: Color(0xffb6b6b6),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'profile',
                                  height: 20.h,
                                  child: const Text('Profile'),
                                ),
                                PopupMenuItem(
                                  value: 'complaints',
                                  height: 20.h,
                                  child: const Text('Complaints'),
                                ),
                                PopupMenuItem(
                                  value: null,
                                  child: Column(
                                    children: [
                                      SizedBox(height: 20.h,),
                                      Container(height: 1.h,
                                      width: 150.w,
                                      color: Colors.grey,)
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'delete_account',
                                  height: 20.h,
                                  child: const Text(
                                    'Delete Account',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'logout',
                                  height: 20.h,
                                  child: const Text('Logout'),
                                ),
                              ];
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // The container holding the PersistentTabView
            Container(
              height: MediaQuery.of(context).size.height - 160.h,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(70.r),
                  topRight: Radius.circular(70.r),
                ),
              ),
              child: ClipRRect(  // ClipRRect ensures the inner content is also clipped within the rounded corners
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(70.r),
                  topRight: Radius.circular(70.r),
                ),
                child: Scaffold(
                  body: PersistentTabView(
                    context,
                    controller: p_controller,
                    screens: _screens(),
                    items: _navBarItems(),
                    backgroundColor: Colors.white, // Transparent to show rounded corners
                    navBarStyle: NavBarStyle.style14,
                    handleAndroidBackButtonPress: true,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> setuser() async{
    name= await getusername();
    print(name);
    email= await getemail();
    print(email);
  }

}

void handleMenuItemClick(BuildContext context, String value, WidgetRef ref) {
  // Handle the click events for each menu item
  switch (value) {
    case 'profile':
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile clicked")),
      );
      break;
    case 'complaints':
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complaints clicked")),
      );
      break;
    case 'delete_account':
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Delete Account clicked")),
      );
      break;
    case 'logout':
      showAlertDialog(context, ref);
      break;
  }
}

void handlefilterItemClick(BuildContext context, String value, WidgetRef ref) {
  // Handle the click events for each menu item
  switch (value) {
    case 'profile':
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile clicked")),
      );
      break;
    case 'complaints':
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complaints clicked")),
      );
      break;
    case 'delete_account':
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Delete Account clicked")),
      );
      break;
    case 'logout':
      showAlertDialog(context, ref);
      break;
  }
}
