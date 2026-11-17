import 'package:flutter/material.dart';
import 'package:turfupp_admin/features/turf_details/turf_details.dart';
import 'package:turfupp_admin/theme/app_theme.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          StatsGrid(),
          SizedBox(height: 32),
          DashboardBottomSection(),
        ],
      ),
    );
  }
}

class StatsGrid extends StatelessWidget {
  const StatsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboardItems = [
      {
        'icon': Icons.receipt_long_rounded,
        'value': '1,234',
        'label': 'Total Bookings',
        'trend': '+12.5%',
        'trendUp': true,
      },
      {
        'icon': Icons.account_balance_wallet_rounded,
        'value': '₹45,678',
        'label': 'Total Earnings',
        'trend': '+8.2%',
        'trendUp': true,
      },
      {
        'icon': Icons.people_rounded,
        'value': '23 / 30',
        'label': 'Approved Owners',
        'trend': '7 pending',
        'trendUp': false,
      },
      {
        'icon': Icons.sports_soccer_rounded,
        'value': '45 / 52',
        'label': 'Active Turfs',
        'trend': '86.5%',
        'trendUp': true,
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        const maxCardWidth = 280.0;
        const spacing = 16.0;

        final cardsPerRow =
            ((constraints.maxWidth + spacing) / (maxCardWidth + spacing))
                .floor()
                .clamp(1, 4);

        final cardWidth =
            (constraints.maxWidth - (cardsPerRow - 1) * spacing) / cardsPerRow;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: dashboardItems.map((item) {
            return SizedBox(
              width: cardWidth,
              child: StatCard(
                icon: item['icon'] as IconData,
                value: item['value'] as String,
                label: item['label'] as String,
                trend: item['trend'] as String,
                trendUp: item['trendUp'] as bool,
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

////////////////////////////////////////////////////////////
/// BOTTOM SECTION
////////////////////////////////////////////////////////////

class DashboardBottomSection extends StatelessWidget {
  const DashboardBottomSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Expanded(child: PendingRequestsSection()),
        SizedBox(width: 20),
        Expanded(child: RecentBookingsSection()),
      ],
    );
  }
}

////////////////////////////////////////////////////////////
/// PENDING REQUESTS
////////////////////////////////////////////////////////////

class PendingRequestsSection extends StatelessWidget {
  const PendingRequestsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: 'Pending Requests',
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 3,
        separatorBuilder: (_, __) => Divider(thickness: 0.2),
        itemBuilder: (_, __) => const PendingRequestCard(),
      ),
    );
  }
}

class PendingRequestCard extends StatelessWidget {
  const PendingRequestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: secondaryColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: secondaryColor.withOpacity(0.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Owner row
          Row(
            children: [
              CircleAvatar(
                backgroundColor: primaryColor.withOpacity(0.15),
                child: const Text(
                  'RK',
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rajesh Kumar',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: onprimaryColor,
                      ),
                    ),
                    SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 12,
                          color: mutedTextColor,
                        ),
                        SizedBox(width: 4),
                        Text(
                          '+91 98765 43210',
                          style: TextStyle(fontSize: 12, color: mutedTextColor),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              StatusChip(text: 'New', color: Colors.orange),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(thickness: 0.3),
          const SizedBox(height: 10),

          // ── Turf name + doc status
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 15,
                color: mutedTextColor,
              ),
              const SizedBox(width: 6),
              const Text(
                'Green Valley Turf',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: onprimaryColor,
                ),
              ),
              const Spacer(),
              StatusChip(text: '✓ Docs submitted', color: Colors.green),
            ],
          ),

          const SizedBox(height: 12),

          // ── Detail grid
          const Row(
            children: [
              Expanded(
                child: DetailTile(
                  icon: Icons.sports_soccer_outlined,
                  label: 'Turf type',
                  value: 'Football • 5-a-side',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: DetailTile(
                  icon: Icons.place_outlined,
                  label: 'Location',
                  value: 'Kozhikode, KL',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              Expanded(
                child: DetailTile(
                  icon: Icons.access_time_outlined,
                  label: 'Requested',
                  value: 'Today, 10:30 AM',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: DetailTile(
                  icon: Icons.currency_rupee,
                  label: 'Rate / hr',
                  value: '₹800',
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ── Check out button
          SizedBox(
            width: double.infinity,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 11),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.withOpacity(0.4)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.open_in_new_rounded, color: Colors.blue, size: 16),
                  SizedBox(width: 8),
                  Text(
                    'Check Out',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const DetailTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: secondaryColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 11, color: mutedTextColor),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: mutedTextColor),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: onprimaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

class RequestActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const RequestActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
////////////////////////////////////////////////////////////
/// RECENT BOOKINGS
////////////////////////////////////////////////////////////

class RecentBookingsSection extends StatelessWidget {
  const RecentBookingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: 'Recent Bookings',
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 3,
        separatorBuilder: (_, __) => Divider(thickness: 0.2),
        itemBuilder: (_, __) => const BookingCard(),
      ),
    );
  }
}

class BookingCard extends StatelessWidget {
  const BookingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: secondaryColor.withOpacity(0.55),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: primaryColor.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // ───────── Venue + Price ─────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.sports_soccer,
                  color: primaryColor,
                  size: 24,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Champions Turf',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: onprimaryColor,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: mutedTextColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Football Turf',
                          style: TextStyle(fontSize: 12, color: mutedTextColor),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    '₹500',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Total',
                    style: TextStyle(fontSize: 11, color: mutedTextColor),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ───────── Divider ─────────
          Container(height: 1, color: Colors.white.withOpacity(0.08)),

          const SizedBox(height: 14),

          // ───────── Date & Time ─────────
          Row(
            children: [
              Expanded(
                child: _InfoItem(
                  icon: Icons.calendar_today_outlined,
                  title: 'Date',
                  value: 'Today',
                ),
              ),

              Container(
                height: 32,
                width: 1,
                color: Colors.white.withOpacity(0.08),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: _InfoItem(
                    icon: Icons.access_time_rounded,
                    title: 'Time',
                    value: '10:00 - 11:00 AM',
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ───────── Booked By ─────────
          Row(
            children: [
              Container(
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.10),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_outline_rounded,
                  size: 18,
                  color: primaryColor,
                ),
              ),

              const SizedBox(width: 10),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Booked by',
                    style: TextStyle(fontSize: 11, color: mutedTextColor),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Amit Sharma',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: onprimaryColor,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              const StatusChip(text: 'Paid', color: Colors.green),
            ],
          ),
        ],
      ),
    );
  }
}

// ───────── Small reusable info widget ─────────

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 17, color: primaryColor),

        const SizedBox(width: 8),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 10, color: mutedTextColor)),

            const SizedBox(height: 2),

            Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: onprimaryColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

////////////////////////////////////////////////////////////
/// REUSABLE COMPONENTS
////////////////////////////////////////////////////////////

class SectionContainer extends StatelessWidget {
  final String title;
  final Widget child;

  const SectionContainer({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: secondaryColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: secondaryColor),
        boxShadow: [
          BoxShadow(
            color: secondaryColor.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: onprimaryColor,
            ),
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  final String text;
  final Color color;

  const StatusChip({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;

  const ActionButton({super.key, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: color, size: 18),
    );
  }
}
