import 'package:flutter/material.dart';
import 'package:turfupp_admin/custom_wigets/booking_source_card.dart';
import 'package:turfupp_admin/theme/app_theme.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final maxCardWidth = 260.0;
              final spacing = 20.0;
              final cardsPerRow =
                  ((constraints.maxWidth + spacing) / (maxCardWidth + spacing))
                      .floor()
                      .clamp(1, 4);
              final cardWidth =
                  (constraints.maxWidth - (cardsPerRow - 1) * spacing) /
                  cardsPerRow;

              final dashboardItems = [
                {
                  'icon': Icons.book_online_outlined,
                  'value': '1234',
                  'label': 'Total Bookings',
                },
                {
                  'icon': Icons.currency_rupee,
                  'value': '₹ 45,678',
                  'label': 'Total Earnings',
                },
                {
                  'icon': Icons.person,
                  'value': '23 / 30',
                  'label': 'Approved Owners',
                },
                {
                  'icon': Icons.sports_soccer,
                  'value': '45 / 52',
                  'label': 'Active Turfs',
                },
              ];

              return Wrap(
                spacing: spacing,
                alignment: WrapAlignment.spaceAround,
                runSpacing: 20,
                children: dashboardItems.map((item) {
                  return SizedBox(
                    width: cardWidth,
                    child: DashboardBox(
                      icon: item['icon'] as IconData,
                      value: item['value'] as String,
                      label: item['label'] as String,
                    ),
                  );
                }).toList(),
              );
            },
          ),

          const SizedBox(height: 28),

          /// =======================
          /// LOWER SECTION
          /// =======================
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// PENDING APPROVALS
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: secondaryColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withOpacity(0.08)),
                    boxShadow: const [
                      BoxShadow(
                        color: shadowColor,
                        blurRadius: 8,
                        spreadRadius: 2,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Pending Requests',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: onprimaryColor,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: onSecondaryColor,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '3 Pending',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: onprimaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      SizedBox(
                        height: 250,
                        child: ListView.separated(
                          itemBuilder: (BuildContext context, int index) {
                            return Padding(
                              padding: const EdgeInsets.only(
                                bottom: 14,
                                top: 5,
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 22,
                                    backgroundColor: primaryColor.withOpacity(
                                      0.15,
                                    ),
                                    child: Icon(
                                      Icons.person,
                                      color: primaryColor,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Owner Name ',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                            color: onprimaryColor,
                                            fontSize: 18,
                                          ),
                                        ),

                                        Text(
                                          'Green Valley Turf',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: mutedTextColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.05),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: const Color(0xFF4ADE80),
                                            boxShadow: [
                                              BoxShadow(
                                                color: (const Color(
                                                  0xFF4ADE80,
                                                )).withOpacity(0.6),
                                                blurRadius: 8,
                                                spreadRadius: 2,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return Divider(
                              thickness: 0.1,
                              height: 16,
                              color: outlineColor,
                            );
                          },
                          itemCount: 3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 20),

              /// LATEST BOOKINGS
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: secondaryColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withOpacity(0.08)),
                    boxShadow: const [
                      BoxShadow(
                        color: shadowColor,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Latest Bookings',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: onprimaryColor,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.white.withOpacity(0.08),
                          ),
                          color: Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.sports_soccer, color: primaryColor),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Turf Name - BookingID#1234',
                                    style: const TextStyle(
                                      color: onprimaryColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '10:00 AM - 11:00 AM',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: onprimaryColor,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      BookingSourceCard(status: 'Online'),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Text(
                              '₹500',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DashboardBox extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const DashboardBox({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        boxShadow: const [
          BoxShadow(color: shadowColor, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primaryColor, size: 26),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              color: onprimaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 13, color: mutedTextColor)),
        ],
      ),
    );
  }
}
