import 'package:flutter/material.dart';
import 'package:turfupp_admin/theme/app_theme.dart';

// ── Data Model ─────────────────────────────────────────────────────────────────

enum BookingStatus { confirmed, cancelled }

class BookingModel {
  final String id;
  final BookingStatus status;
  final String customerName;
  final String customerId;
  final String timeSlot;
  final int slotPrice;
  final int advance;
  final int platformFee;
  final int remaining;

  const BookingModel({
    required this.id,
    required this.status,
    required this.customerName,
    required this.customerId,
    required this.timeSlot,
    required this.slotPrice,
    required this.advance,
    required this.platformFee,
    required this.remaining,
  });

  int get total => slotPrice + platformFee;
  String get avatarLetter => customerName[0].toUpperCase();
}

// ── Sample Data ────────────────────────────────────────────────────────────────

final List<BookingModel> sampleBookings = [
  const BookingModel(
    id: '#BK10239',
    status: BookingStatus.confirmed,
    customerName: 'Akshay',
    customerId: 'TU000231',
    timeSlot: '7–8 PM',
    slotPrice: 1200,
    advance: 120,
    platformFee: 10,
    remaining: 1080,
  ),
  const BookingModel(
    id: '#BK10240',
    status: BookingStatus.confirmed,
    customerName: 'Rahul',
    customerId: 'TU000198',
    timeSlot: '9–10 AM',
    slotPrice: 1000,
    advance: 100,
    platformFee: 10,
    remaining: 900,
  ),
  const BookingModel(
    id: '#BK10241',
    status: BookingStatus.cancelled,
    customerName: 'Meera',
    customerId: 'TU000305',
    timeSlot: '5–6 PM',
    slotPrice: 1500,
    advance: 150,
    platformFee: 10,
    remaining: 1350,
  ),
  const BookingModel(
    id: '#BK10242',
    status: BookingStatus.cancelled,
    customerName: 'Arjun',
    customerId: 'TU000412',
    timeSlot: '11AM–12PM',
    slotPrice: 800,
    advance: 80,
    platformFee: 10,
    remaining: 720,
  ),
  const BookingModel(
    id: '#BK10243',
    status: BookingStatus.confirmed,
    customerName: 'Priya',
    customerId: 'TU000089',
    timeSlot: '6–7 PM',
    slotPrice: 1200,
    advance: 120,
    platformFee: 10,
    remaining: 1080,
  ),
  const BookingModel(
    id: '#BK10244',
    status: BookingStatus.confirmed,
    customerName: 'Dev',
    customerId: 'TU000521',
    timeSlot: '8–9 AM',
    slotPrice: 1000,
    advance: 100,
    platformFee: 10,
    remaining: 900,
  ),
];

// ── Status Helpers ─────────────────────────────────────────────────────────────

extension BookingStatusX on BookingStatus {
  String get label {
    switch (this) {
      case BookingStatus.confirmed:
        return 'Confirmed';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get color {
    switch (this) {
      case BookingStatus.confirmed:
        return const Color(0xFF059669);
      case BookingStatus.cancelled:
        return const Color(0xFFDC2626);
    }
  }
}

// ── Main Grid Screen ───────────────────────────────────────────────────────────

class BookingFee extends StatelessWidget {
  final List<BookingModel> bookings;

  const BookingFee({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.95,
      ),
      itemCount: bookings.length,
      itemBuilder: (context, index) => BookingCard(booking: bookings[index]),
    );
  }
}

// ── Booking Card ───────────────────────────────────────────────────────────────

class BookingCard extends StatelessWidget {
  final BookingModel booking;

  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: secondaryColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08), width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _StatusHeader(booking: booking),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _CustomerRow(booking: booking),

                  const SizedBox(height: 16),

                  _InfoRow(label: 'Slot', value: booking.timeSlot),

                  const SizedBox(height: 6),

                  _InfoRow(label: 'Price', value: '₹${booking.slotPrice}'),

                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.03),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _PayChip(
                          label: 'Advance',
                          amount: '₹${booking.advance}',
                          badge: 'Paid',
                          isPaid: true,
                        ),

                        const SizedBox(height: 8),

                        _PayChip(
                          label: 'Platform',
                          amount: '₹${booking.platformFee}',
                          badge: 'Paid',
                          isPaid: true,
                        ),

                        const SizedBox(height: 8),

                        _PayChip(
                          label: 'Balance',
                          amount: '₹${booking.remaining}',
                          badge: 'Due',
                          isPaid: false,
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: TextStyle(
                          color: Colors.white.withOpacity(.55),
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        '₹${booking.total}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const Divider(height: 1, color: Colors.white10),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: _CardButton(
                    label: 'User Activity',
                    icon: Icons.person_search_rounded,
                    onTap: () {
                      // TODO: navigate to user profile
                    },
                  ),
                ),

                if (booking.status != BookingStatus.cancelled) ...[
                  const SizedBox(width: 6),
                  Expanded(
                    child: _CardButton(
                      label: 'Cancel',
                      icon: Icons.cancel_rounded,
                      isDanger: true,
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: const Color(0xFF1A1A2E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            title: const Text(
                              'Cancel Booking?',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            content: Text(
                              'Cancel ${booking.id} for ${booking.customerName}? This cannot be undone.',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: Text(
                                  'Keep it',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.5),
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text(
                                  'Yes, Cancel',
                                  style: TextStyle(
                                    color: Color(0xFFDC2626),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Status Header ──────────────────────────────────────────────────────────────

class _StatusHeader extends StatelessWidget {
  final BookingModel booking;
  const _StatusHeader({required this.booking});

  @override
  Widget build(BuildContext context) {
    final color = booking.status.color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.07)),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            booking.status.label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Text(
            booking.id,
            style: TextStyle(
              color: Colors.white.withOpacity(0.35),
              fontSize: 9,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Customer Row ───────────────────────────────────────────────────────────────

class _CustomerRow extends StatelessWidget {
  final BookingModel booking;
  const _CustomerRow({required this.booking});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                booking.customerName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: const Color(0xFF06B6D4).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  booking.customerId,
                  style: const TextStyle(
                    color: Color(0xFF06B6D4),
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Info Row ───────────────────────────────────────────────────────────────────

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.45), fontSize: 10),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ── Pay Chip ───────────────────────────────────────────────────────────────────

class _PayChip extends StatelessWidget {
  final String label;
  final String amount;
  final String badge;
  final bool isPaid;

  const _PayChip({
    required this.label,
    required this.amount,
    required this.badge,
    required this.isPaid,
  });

  @override
  Widget build(BuildContext context) {
    final color = isPaid ? const Color(0xFF059669) : const Color(0xFFDC2626);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.07),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.18)),
      ),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.85),
                fontSize: 9,
              ),
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Text(
              badge,
              style: TextStyle(
                color: color,
                fontSize: 8,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Action Buttons ─────────────────────────────────────────────────────────────

class _CardButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isDanger;
  final VoidCallback onTap;

  const _CardButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: isDanger
              ? secondaryColor.withOpacity(0.06)
              : Colors.white.withOpacity(0.06),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: isDanger
                ? const Color(0xFFDC2626)
                : Colors.white.withOpacity(0.12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isDanger ? const Color(0xFFDC2626) : Colors.white,
              size: 11,
            ),
            const SizedBox(width: 3),
            Text(
              label,
              style: TextStyle(
                color: isDanger ? const Color(0xFFDC2626) : Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
