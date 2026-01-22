import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

/// ------------------
/// BOOKING MODEL
/// ------------------
class Booking {
  final String id;
  final String timeSlot;
  final String source;
  final double price;
  final String date;
  final String customerName;

  Booking({
    required this.id,
    required this.timeSlot,
    required this.source,
    required this.price,
    required this.date,
    this.customerName = 'Guest User',
  });
}

/// ------------------
/// MAIN SCREEN
/// ------------------
class TurfDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> turf;

  const TurfDetailsScreen({super.key, required this.turf});

  @override
  State<TurfDetailsScreen> createState() => _TurfDetailsScreenState();
}

class _TurfDetailsScreenState extends State<TurfDetailsScreen> {
  String activeFilter = 'upcoming';
  bool isToggled = true;

  final Map<String, dynamic> turfDetails = {
    'name': 'Green Valley Sports Turf',
    'ownerId': 'TRF-2024-001',
    'ownerName': 'John Mitchell',
    'totalOnlineBookings': 127,
    'totalOfflineBookings': 89,
    'rating': 4.8,
    'location': 'Downtown Sports Complex',
  };

  final Map<String, List<Booking>> bookingsData = {
    'upcoming': [
      Booking(
        id: 'BK-001',
        timeSlot: '10:00 AM - 11:00 AM',
        source: 'Online',
        price: 1200,
        date: 'Jan 10, 2026',
        customerName: 'Alex Johnson',
      ),
      Booking(
        id: 'BK-002',
        timeSlot: '02:00 PM - 03:00 PM',
        source: 'Offline',
        price: 1000,
        date: 'Jan 11, 2026',
        customerName: 'Maria Garcia',
      ),
      Booking(
        id: 'BK-003',
        timeSlot: '05:00 PM - 06:00 PM',
        source: 'Online',
        price: 1500,
        date: 'Jan 12, 2026',
        customerName: 'David Chen',
      ),
      Booking(
        id: 'BK-004',
        timeSlot: '07:00 PM - 08:00 PM',
        source: 'Online',
        price: 1800,
        date: 'Jan 13, 2026',
        customerName: 'Sarah Wilson',
      ),
    ],
    'completed': [
      Booking(
        id: 'BK-105',
        timeSlot: '09:00 AM - 10:00 AM',
        source: 'Online',
        price: 1200,
        date: 'Jan 05, 2026',
        customerName: 'Mike Brown',
      ),
      Booking(
        id: 'BK-106',
        timeSlot: '03:00 PM - 04:00 PM',
        source: 'Offline',
        price: 1100,
        date: 'Jan 04, 2026',
        customerName: 'Emma Davis',
      ),
    ],
    'canceled': [
      Booking(
        id: 'BK-208',
        timeSlot: '11:00 AM - 12:00 PM',
        source: 'Offline',
        price: 900,
        date: 'Jan 08, 2026',
        customerName: 'Tom Anderson',
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final currentBookings = bookingsData[activeFilter] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D12),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF0D0D12),
            border: Border(
              bottom: BorderSide(color: Colors.white.withOpacity(0.05)),
            ),
          ),
          child: SafeArea(
            child: Row(
              children: [
                GlassIconButton(
                  icon: Icons.arrow_back_ios_new,
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 20),
                const Expanded(
                  child: Text(
                    'Turf Details',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // Status Toggle
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white.withOpacity(0.08)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isToggled
                              ? const Color(0xFF4ADE80)
                              : Colors.redAccent,
                          boxShadow: [
                            BoxShadow(
                              color:
                                  (isToggled
                                          ? const Color(0xFF4ADE80)
                                          : Colors.redAccent)
                                      .withOpacity(0.6),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        isToggled ? 'Active' : 'Inactive',
                        style: TextStyle(
                          color: isToggled
                              ? const Color(0xFF4ADE80)
                              : Colors.redAccent,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Transform.scale(
                        scale: 0.75,
                        child: CupertinoSwitch(
                          value: isToggled,
                          activeColor: const Color(0xFF4ADE80),
                          trackColor: Colors.redAccent.withOpacity(0.5),
                          onChanged: (value) =>
                              setState(() => isToggled = value),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),
                GlassIconButton(icon: Icons.more_vert, onPressed: () {}),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ==================== TURF INFO CARD ====================
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF1A1A23), Color(0xFF16161D)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.06)),
                  ),
                  child: Row(
                    children: [
                      // Turf Avatar
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6366F1).withOpacity(0.4),
                              blurRadius: 24,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.sports_soccer,
                          color: Colors.white,
                          size: 48,
                        ),
                      ),
                      const SizedBox(width: 28),
                      // Turf Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              turfDetails['name'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  color: Colors.grey[500],
                                  size: 16,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  turfDetails['location'],
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                InfoBadge(
                                  icon: Icons.person_outline,
                                  label: 'Owner',
                                  value: turfDetails['ownerName'],
                                  color: const Color(0xFF6366F1),
                                ),
                                const SizedBox(width: 32),
                                InfoBadge(
                                  icon: Icons.tag,
                                  label: 'Turf ID',
                                  value: turfDetails['ownerId'],
                                  color: const Color(0xFF10B981),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Analytics Button
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(
                                  0xFF10B981,
                                ).withOpacity(0.25),
                              ),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.bar_chart_rounded,
                                  color: Color(0xFF10B981),
                                  size: 18,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'Analytics',
                                  style: TextStyle(
                                    color: Color(0xFF10B981),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ==================== STATS ROW ====================
                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        label: 'Online Bookings',
                        value: turfDetails['totalOnlineBookings'].toString(),
                        icon: Icons.language_rounded,
                        gradientColors: [
                          Color(0xFF6366F1).withOpacity(0.7),
                          Color(0xFF8B5CF6).withOpacity(0.7),
                        ],
                        trend: '+12%',
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: StatCard(
                        label: 'Offline Bookings',
                        value: turfDetails['totalOfflineBookings'].toString(),
                        icon: Icons.storefront_rounded,
                        gradientColors: [
                          Color(0xFF10B981).withOpacity(0.7),
                          Color(0xFF34D399).withOpacity(0.7),
                        ],
                        trend: '+8%',
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: StatCard(
                        label: 'Total Revenue',
                        value: '₹45,600',
                        icon: Icons.account_balance_wallet_rounded,
                        gradientColors: [
                          Color(0xFFF59E0B).withOpacity(0.7),
                          Color(0xFFFBBF24).withOpacity(0.7),
                        ],
                        trend: '+23%',
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: StatCard(
                        label: 'This Month',
                        value: '34',
                        icon: Icons.calendar_today_rounded,
                        gradientColors: [
                          Color(0xFFEC4899).withOpacity(0.7),
                          Color(0xFFF472B6).withOpacity(0.7),
                        ],
                        trend: '+5%',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // ==================== BOOKING SECTION HEADER ====================
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      width: 4,
                      height: 28,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      'Booking History',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // ==================== FILTER CHIPS ====================
                Row(
                  children: [
                    FilterChipButton(
                      label: 'Upcoming',
                      count: bookingsData['upcoming']?.length ?? 0,
                      isActive: activeFilter == 'upcoming',
                      color: const Color(0xFF6366F1),
                      icon: Icons.schedule_rounded,
                      onPressed: () =>
                          setState(() => activeFilter = 'upcoming'),
                    ),
                    const SizedBox(width: 12),
                    FilterChipButton(
                      label: 'Completed',
                      count: bookingsData['completed']?.length ?? 0,
                      isActive: activeFilter == 'completed',
                      color: const Color(0xFF10B981),
                      icon: Icons.check_circle_outline_rounded,
                      onPressed: () =>
                          setState(() => activeFilter = 'completed'),
                    ),
                    const SizedBox(width: 12),
                    FilterChipButton(
                      label: 'Canceled',
                      count: bookingsData['canceled']?.length ?? 0,
                      isActive: activeFilter == 'canceled',
                      color: const Color(0xFFEF4444),
                      icon: Icons.cancel_outlined,
                      onPressed: () =>
                          setState(() => activeFilter = 'canceled'),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A23),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.06)),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: SizedBox(
                      height: 420,
                      child: Theme(
                        data: Theme.of(context).copyWith(
                          dividerColor: Colors.white.withOpacity(0.05),
                        ),
                        child: DataTable2(
                          columnSpacing: 20,
                          horizontalMargin: 28,
                          minWidth: 900,
                          headingRowHeight: 60,
                          dataRowHeight: 76,
                          headingRowColor: WidgetStateProperty.all(
                            Colors.white.withOpacity(0.03),
                          ),
                          columns: [
                            DataColumn2(
                              label: Text(
                                'BOOKING ID',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              size: ColumnSize.M,
                            ),
                            DataColumn2(
                              label: Text(
                                'CUSTOMER',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              size: ColumnSize.L,
                            ),
                            DataColumn2(
                              label: Text(
                                'DATE',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              size: ColumnSize.M,
                            ),
                            DataColumn2(
                              label: Text(
                                'TIME SLOT',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              size: ColumnSize.L,
                            ),
                            DataColumn2(
                              label: Text(
                                'SOURCE',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              size: ColumnSize.S,
                            ),
                            DataColumn2(
                              label: Text(
                                'AMOUNT',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              size: ColumnSize.S,
                            ),
                            DataColumn2(
                              label: Text(
                                'ACTIONS',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              size: ColumnSize.S,
                            ),
                          ],
                          rows: currentBookings.asMap().entries.map((entry) {
                            final index = entry.key;
                            final booking = entry.value;
                            final statusColor = switch (activeFilter) {
                              'completed' => const Color(0xFF10B981),
                              'canceled' => const Color(0xFFEF4444),
                              _ => const Color(0xFF6366F1),
                            };

                            final isOnline =
                                booking.source.toLowerCase() == 'online';
                            final sourceColor = isOnline
                                ? const Color(0xFF6366F1)
                                : const Color(0xFF10B981);

                            return DataRow2(
                              color: WidgetStateProperty.resolveWith<Color?>((
                                states,
                              ) {
                                if (states.contains(WidgetState.hovered))
                                  return Colors.white.withOpacity(0.05);
                                return index.isEven
                                    ? Colors.transparent
                                    : Colors.white.withOpacity(0.02);
                              }),
                              cells: [
                                // Booking ID Cell
                                DataCell(
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: statusColor.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: statusColor.withOpacity(0.3),
                                      ),
                                    ),
                                    child: Text(
                                      booking.id,
                                      style: TextStyle(
                                        color: statusColor,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                // Customer Cell
                                DataCell(
                                  Text(
                                    booking.customerName,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                // Date Cell
                                DataCell(
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_today_outlined,
                                        color: Colors.grey[500],
                                        size: 15,
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        booking.date,
                                        style: TextStyle(
                                          color: Colors.grey[300],
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Time Slot Cell
                                DataCell(
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.05),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.access_time_rounded,
                                          color: Colors.grey[400],
                                          size: 15,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          booking.timeSlot,
                                          style: TextStyle(
                                            color: Colors.grey[300],
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // Source Badge Cell
                                DataCell(
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: sourceColor.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          isOnline
                                              ? Icons.language_rounded
                                              : Icons.storefront_rounded,
                                          color: sourceColor,
                                          size: 14,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          booking.source,
                                          style: TextStyle(
                                            color: sourceColor,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // Amount Cell
                                DataCell(
                                  Text(
                                    '₹ ${booking.price.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                // Actions Cell
                                DataCell(
                                  Row(
                                    children: [
                                      Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () {},
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withOpacity(
                                                0.05,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: const Icon(
                                              Icons.visibility_outlined,
                                              color: Color(0xFF6366F1),
                                              size: 18,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () {},
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withOpacity(
                                                0.05,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: const Icon(
                                              Icons.more_horiz,
                                              color: Colors.grey,
                                              size: 18,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ====================
/// REUSABLE WIDGETS (Used 3+ times)
/// ====================

/// Glass Icon Button - Used 6 times
class GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const GlassIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: Icon(icon, color: Colors.white70, size: 20),
        ),
      ),
    );
  }
}

/// Info Badge - Used 2 times (kept for cleaner code)
class InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const InfoBadge({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Stat Card - Used 4 times
class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final List<Color> gradientColors;
  final String trend;

  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.gradientColors,
    required this.trend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: gradientColors.first.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 22),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.trending_up,
                      color: Colors.white,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      trend,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.85),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// Filter Chip Button - Used 3 times
class FilterChipButton extends StatelessWidget {
  final String label;
  final int count;
  final bool isActive;
  final Color color;
  final IconData icon;
  final VoidCallback onPressed;

  const FilterChipButton({
    super.key,
    required this.label,
    required this.count,
    required this.isActive,
    required this.color,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: isActive ? color : Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isActive ? color : Colors.white.withOpacity(0.08),
            ),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: isActive ? Colors.white : color),
              const SizedBox(width: 10),
              Text(
                label,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.grey[300],
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isActive
                      ? Colors.white.withOpacity(0.2)
                      : color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  count.toString(),
                  style: TextStyle(
                    color: isActive ? Colors.white : color,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
