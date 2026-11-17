import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:turfupp_admin/custom_wigets/custom%20_searchbar.dart';
import 'package:turfupp_admin/custom_wigets/custom_drawer.dart';
import 'package:turfupp_admin/features/LOGIN/login_screen.dart';
import 'package:turfupp_admin/features/booking/booking_screen.dart';
import 'package:turfupp_admin/features/booking_fee/booking_fee.dart';
import 'package:turfupp_admin/features/dashboard/dashboard.dart';
import 'package:turfupp_admin/features/management_fee/management_fee.dart';
import 'package:turfupp_admin/features/owner_management_screen/owner_management_screen.dart';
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

  String _selectedFilter = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  String _managementSearchQuery = '';
  final TextEditingController _managementSearchController =
      TextEditingController();

  final List<Map<String, dynamic>> _turfs = [
    {
      'turfName': 'Greenfield Turf',
      'ownerName': 'John Doe',
      'turfId': 'TURF001',
      'onlineBookings': 45,
      'offlineBookings': 23,
      'isActive': true,
    },
    {
      'turfName': 'Sunshine Arena',
      'ownerName': 'Jane Smith',
      'turfId': 'TURF002',
      'onlineBookings': 32,
      'offlineBookings': 18,
      'isActive': false,
    },
    {
      'turfName': 'Victory Ground',
      'ownerName': 'Mike Johnson',
      'turfId': 'TURF003',
      'onlineBookings': 67,
      'offlineBookings': 41,
      'isActive': true,
    },
    {
      'turfName': 'Elite Sports Hub',
      'ownerName': 'Sarah Williams',
      'turfId': 'TURF004',
      'onlineBookings': 89,
      'offlineBookings': 56,
      'isActive': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    if (Supabase.instance.client.auth.currentUser == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      });
    }
    _tabController = TabController(length: 6, vsync: this, initialIndex: 0);
    _tabController.addListener(() {
      setState(() {
        if (_tabController.index != 1) {
          _selectedFilter = 'All';
          _searchQuery = '';
          _searchController.clear();
        }
        if (_tabController.index != 3) {
          _managementSearchQuery = '';
          _managementSearchController.clear();
        }
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _managementSearchController.dispose();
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
                AppBar(
                  toolbarHeight: 70,
                  automaticallyImplyLeading: false,
                  backgroundColor: secondaryColor,
                  centerTitle: false,
                  title: _tabController.index == 0
                      ? Row(
                          children: [
                            Text(
                              "TurfUpp",
                              style: TextStyle(
                                height: 1,
                                color: primaryColor,
                                fontSize: 26,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: primaryColor.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                children: const [
                                  Icon(
                                    Icons.calendar_today,
                                    size: 16,
                                    color: primaryColor,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Feb 9, 2026',
                                    style: TextStyle(
                                      color: primaryColor,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      : _tabController.index == 1
                      ? Row(
                          children: [
                            Text(
                              "Turfs",
                              style: TextStyle(
                                height: 1,
                                color: tertiaryColor,
                                fontSize: 22,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 40),
                            TurfFilterButton(
                              label: 'All',
                              count: _turfs.length,
                              isSelected: _selectedFilter == 'All',
                              onTap: () {
                                setState(() => _selectedFilter = 'All');
                              },
                            ),
                            const SizedBox(width: 12),
                            TurfFilterButton(
                              label: 'Active',
                              count: _turfs
                                  .where((t) => t['isActive'] == true)
                                  .length,
                              isSelected: _selectedFilter == 'Active',
                              onTap: () {
                                setState(() => _selectedFilter = 'Active');
                              },
                              color: Colors.greenAccent,
                            ),
                            const SizedBox(width: 12),
                            TurfFilterButton(
                              label: 'Inactive',
                              count: _turfs
                                  .where((t) => t['isActive'] == false)
                                  .length,
                              isSelected: _selectedFilter == 'Inactive',
                              onTap: () {
                                setState(() => _selectedFilter = 'Inactive');
                              },
                              color: Colors.redAccent,
                            ),
                            const Spacer(),
                            CustomSearchBar(
                              controller: _searchController,
                              onChanged: (query) {
                                setState(() => _searchQuery = query);
                              },
                              onClear: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                              searchQuery: _searchQuery,
                              hintText: 'Search by Turf Name or Owner Name',
                              width: 300,
                            ),
                          ],
                        )
                      : _tabController.index == 3
                      ? Row(
                          children: [
                            Text(
                              "Management Fee",
                              style: TextStyle(
                                height: 1,
                                color: tertiaryColor,
                                fontSize: 22,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            CustomSearchBar(
                              controller: _managementSearchController,
                              onChanged: (query) {
                                setState(() => _managementSearchQuery = query);
                              },
                              onClear: () {
                                _managementSearchController.clear();
                                setState(() => _managementSearchQuery = '');
                              },
                              searchQuery: _managementSearchQuery,
                              hintText: 'Search by Turf Name or Owner Name',
                              width: 300,
                            ),
                          ],
                        )
                      : _tabController.index == 5
                      ? Row(
                          children: [
                            Text(
                              "Owner Management",
                              style: TextStyle(
                                height: 1,
                                color: tertiaryColor,
                                fontSize: 22,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Text(
                              _tabController.index == 2
                                  ? 'Bookings'
                                  : 'Booking Fee',
                              style: TextStyle(
                                height: 1,
                                color: tertiaryColor,
                                fontSize: 22,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            CustomSearchBar(
                              controller: _managementSearchController,
                              onChanged: (query) {
                                setState(() => _managementSearchQuery = query);
                              },
                              onClear: () {
                                _managementSearchController.clear();
                                setState(() => _managementSearchQuery = '');
                              },
                              searchQuery: _managementSearchQuery,
                              hintText:
                                  'Search by User Name or Booking ID or User ID',
                              width: 300,
                            ),
                          ],
                        ),
                ),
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
                          turfs: _turfs,
                          selectedFilter: _selectedFilter,
                          searchQuery: _searchQuery,
                        ),
                        BookingScreen(),
                        ManagementFee(searchQuery: _managementSearchQuery),
                        BookingFee(bookings: sampleBookings),
                        OwnerManagementScreen(),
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

class TurfFilterButton extends StatelessWidget {
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? color;

  const TurfFilterButton({
    super.key,
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? (color ?? primaryColor).withOpacity(0.15)
              : Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? (color ?? primaryColor)
                : Colors.white.withOpacity(0.1),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected ? (color ?? primaryColor) : Colors.grey[400],
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? (color ?? primaryColor)
                    : Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  color: isSelected ? secondaryColor : Colors.grey[500],
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
