import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:turfupp_admin/custom_wigets/custom_button.dart';
import 'package:turfupp_admin/theme/app_theme.dart';

class OwnerTurfScreen extends StatefulWidget {
  final List<Map<String, dynamic>> turfs;

  const OwnerTurfScreen({super.key, required this.turfs});

  @override
  State<OwnerTurfScreen> createState() => _OwnerTurfScreenState();
}

class _OwnerTurfScreenState extends State<OwnerTurfScreen> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 1.25,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: widget.turfs.length,
      itemBuilder: (context, index) {
        final turf = widget.turfs[index];
        return TurfCard(
          turf: turf,
          onToggleStatus: () {
            setState(() {
              turf['isActive'] = !(turf['isActive'] ?? true);
            });
          },
          onViewBookings: () {
            // Handle view bookings navigation
            print('View bookings for ${turf['turfName']}');
          },
          onViewNotifications: () {
            // Handle notifications navigation
            print('View notifications for ${turf['turfName']}');
          },
        );
      },
    );
  }
}

class TurfCard extends StatefulWidget {
  final Map<String, dynamic> turf;
  final VoidCallback onToggleStatus;
  final VoidCallback onViewBookings;
  final VoidCallback onViewNotifications;

  const TurfCard({
    super.key,
    required this.turf,
    required this.onToggleStatus,
    required this.onViewBookings,
    required this.onViewNotifications,
  });

  @override
  State<TurfCard> createState() => _TurfCardState();
}

class _TurfCardState extends State<TurfCard> {
  late bool notificationsEnabled;

  @override
  void initState() {
    super.initState();
    notificationsEnabled = widget.turf['notificationsEnabled'] ?? true;
  }

  @override
  Widget build(BuildContext context) {
    final turfName = widget.turf['turfName'] ?? 'Unknown Turf';
    final ownerName = widget.turf['ownerName'] ?? 'Unknown Owner';
    final turfId = widget.turf['turfId'] ?? 'N/A';
    final onlineBookings = widget.turf['onlineBookings'] ?? 0;
    final offlineBookings = widget.turf['offlineBookings'] ?? 0;
    final hasNewRequests = widget.turf['hasNewRequests'] ?? false;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: secondaryColor.withOpacity(0.9),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      turfName,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Owner: $ownerName',
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
                Stack(
                  children: [
                    CupertinoSwitch(
                      value: notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          notificationsEnabled = value;
                          widget.turf['notificationsEnabled'] = value;
                        });
                        widget.onViewNotifications();
                      },
                      activeColor: Colors.green,
                    ),
                    if (hasNewRequests && notificationsEnabled)
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'ID: $turfId',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[700],
                  fontFamily: 'monospace',
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: BookingInfoTile(
                    icon: Icons.online_prediction,
                    label: 'Online',
                    count: onlineBookings,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: BookingInfoTile(
                    icon: Icons.store,
                    label: 'Offline',
                    count: offlineBookings,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            CustomButton(
              onPressed: widget.onViewBookings,
              label: 'View All Bookings',
              iconData: Icons.calendar_month,
              inverse: true,
            ),
          ],
        ),
      ),
    );
  }
}

class BookingInfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;
  final Color color;

  const BookingInfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            '$count',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
        ],
      ),
    );
  }
}
