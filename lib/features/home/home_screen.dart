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

  // Controllers for OwnerTurfScreen filters
  String _selectedFilter = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  // Sample turf data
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
    _tabController = TabController(length: 5, vsync: this, initialIndex: 0);
    _tabController.addListener(() {
      setState(() {
        // Reset filters when switching tabs
        if (_tabController.index != 1) {
          _selectedFilter = 'All';
          _searchQuery = '';
          _searchController.clear();
        }
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _updateFilter(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
  }

  void _updateSearch(String query) {
    setState(() {
      _searchQuery = query;
    });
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
                // Dynamic AppBar based on selected tab
                AppBar(
                  toolbarHeight: 70,
                  automaticallyImplyLeading: false,
                  backgroundColor: secondaryColor,
                  centerTitle: false,
                  title: _tabController.index == 0
                      ? Text(
                          "TurfUpp",
                          style: TextStyle(
                            height: 1,
                            color: primaryColor,
                            fontSize: 26,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w900,
                          ),
                        )
                      : _tabController.index == 1
                      ? _buildTurfScreenAppBarContent()
                      : Text(
                          _getTabTitle(),
                          style: TextStyle(
                            height: 1,
                            color: tertiaryColor,
                            fontSize: 22,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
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
                          turfs: _turfs,
                          selectedFilter: _selectedFilter,
                          searchQuery: _searchQuery,
                        ),
                        BookingScreen(),
                        Center(
                          child: Text(
                            'Management Fee',
                            style: TextStyle(color: onTertiaryColor),
                          ),
                        ),
                        Center(
                          child: Text(
                            'Booking Fee',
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

  String _getTabTitle() {
    switch (_tabController.index) {
      case 2:
        return 'Bookings';
      case 3:
        return 'Management Fee';
      case 4:
        return 'Booking Fee';
      default:
        return 'TurfUpp';
    }
  }

  Widget _buildTurfScreenAppBarContent() {
    return Row(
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

        // Filter Buttons
        _FilterButton(
          label: 'All',
          count: _turfs.length,
          isSelected: _selectedFilter == 'All',
          onTap: () => _updateFilter('All'),
        ),
        const SizedBox(width: 12),
        _FilterButton(
          label: 'Active',
          count: _turfs.where((turf) => turf['isActive'] == true).length,
          isSelected: _selectedFilter == 'Active',
          onTap: () => _updateFilter('Active'),
          color: Colors.greenAccent,
        ),
        const SizedBox(width: 12),
        _FilterButton(
          label: 'Inactive',
          count: _turfs.where((turf) => turf['isActive'] == false).length,
          isSelected: _selectedFilter == 'Inactive',
          onTap: () => _updateFilter('Inactive'),
          color: Colors.redAccent,
        ),

        const Spacer(),

        // Search Bar
        Container(
          width: 280,
          height: 38,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
          ),
          child: TextField(
            controller: _searchController,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            onChanged: _updateSearch,
            decoration: InputDecoration(
              hintText: 'Search turfs...',
              hintStyle: TextStyle(color: Colors.grey[500], fontSize: 13),
              prefixIcon: Icon(Icons.search, color: primaryColor, size: 18),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(
                        Icons.clear,
                        color: Colors.grey,
                        size: 16,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        _searchController.clear();
                        _updateSearch('');
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Filter Button Widget
class _FilterButton extends StatelessWidget {
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? color;

  const _FilterButton({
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
