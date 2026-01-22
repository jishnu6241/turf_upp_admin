import 'package:flutter/material.dart';
import 'package:turfupp_admin/custom_wigets/custom_drawer.dart';
import 'package:turfupp_admin/features/booking/booking_screen.dart';
import 'package:turfupp_admin/features/dashboard/dashboard.dart';
import 'package:turfupp_admin/features/owner_turf_screen/owner_turf_screen.dart';
import 'package:turfupp_admin/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 0);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      body: Row(
        children: [
          CustomDrawer(tabController: _tabController),

          Expanded(
            child: Column(
              children: [
                if (_tabController.index == 0)
                  AppBar(
                    toolbarHeight: 70,
                    automaticallyImplyLeading: false,
                    backgroundColor: secondaryColor,
                    centerTitle: false,
                    title: Text(
                      "TurfUpp",
                      style: TextStyle(
                        height: 1,
                        color: primaryColor,
                        fontSize: 26,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),

                // Tab Content
                Expanded(
                  child: Material(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.black,
                    child: TabBarView(
                      controller: _tabController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        Dashboard(),
                        OwnerTurfScreen(
                          turfs: [
                            {
                              'turfName': 'Greenfield Turf',
                              'ownerName': 'John Doe',
                              'turfId': 'TURF001',
                              'isActive': true,
                            },
                            {
                              'turfName': 'Sunshine Arena',
                              'ownerName': 'Jane Smith',
                              'turfId': 'TURF002',
                              'isActive': false,
                            },
                          ],
                        ),
                        BookingScreen(),
                        Center(
                          child: Text(
                            'Management Fee',
                            style: TextStyle(color: onTertiaryColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
