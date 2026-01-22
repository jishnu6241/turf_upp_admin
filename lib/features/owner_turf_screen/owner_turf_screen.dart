import 'package:flutter/material.dart';
import 'package:turfupp_admin/custom_wigets/custom_button.dart';
import 'package:turfupp_admin/features/turf_details/turf_details.dart';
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
        crossAxisSpacing: 14,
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
            print('View bookings for ${turf['turfName']}');
          },
          onViewNotifications: () {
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
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final turfName = widget.turf['turfName'] ?? 'Unknown Turf';
    final ownerName = widget.turf['ownerName'] ?? 'Unknown Owner';
    final turfId = widget.turf['turfId'] ?? 'N/A';
    final onlineBookings = widget.turf['onlineBookings'] ?? 0;
    final offlineBookings = widget.turf['offlineBookings'] ?? 0;
    final isActive = widget.turf['isActive'] ?? true;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isHovered ? 1.02 : 1.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              secondaryColor.withOpacity(0.95),
              secondaryColor.withOpacity(0.85),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: _isHovered
                  ? primaryColor.withOpacity(0.3)
                  : Colors.black.withOpacity(0.2),
              blurRadius: _isHovered ? 20 : 12,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: _isHovered
                ? primaryColor.withOpacity(0.5)
                : Colors.white.withOpacity(0.1),
            width: 1.5,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Background pattern
              Positioned(
                top: -20,
                right: -20,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        primaryColor.withOpacity(0.1),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // Main content
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                turfName,
                                style: const TextStyle(
                                  fontSize: 24,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.person_outline,
                                    size: 14,
                                    color: Colors.grey[400],
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      ownerName,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey[400],
                                        fontWeight: FontWeight.w500,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // Status indicator
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: isActive
                                ? Colors.green.withOpacity(0.2)
                                : Colors.red.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isActive
                                  ? Colors.green.withOpacity(0.5)
                                  : Colors.red.withOpacity(0.5),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: isActive ? Colors.green : Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                isActive ? 'Active' : 'Inactive',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: isActive ? Colors.green : Colors.red,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    // Turf ID badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            primaryColor.withOpacity(0.15),
                            primaryColor.withOpacity(0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: primaryColor.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.fingerprint,
                            size: 14,
                            color: primaryColor.withOpacity(0.8),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'ID: $turfId',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[300],
                              fontWeight: FontWeight.w600,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Booking statistics
                    Flexible(
                      child: Row(
                        children: [
                          Expanded(
                            child: BookingInfoTile(
                              icon: Icons.language,
                              label: 'Online',
                              count: onlineBookings,
                              color: const Color(0xFF4CAF50),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: BookingInfoTile(
                              icon: Icons.storefront_rounded,
                              label: 'Offline',
                              count: offlineBookings,
                              color: const Color(0xFFFF9800),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // View details button
                    SizedBox(
                      height: 32,
                      child: CustomButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  TurfDetailsScreen(turf: widget.turf),
                            ),
                          );
                        },
                        label: 'View Details',
                        iconData: Icons.arrow_forward_rounded,
                        inverse: true,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withOpacity(0.15), color.withOpacity(0.08)],
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3), width: 1.5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 15),
          ),
          const SizedBox(height: 3),
          Text(
            '$count',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: color,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              color: Colors.grey[400],
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
