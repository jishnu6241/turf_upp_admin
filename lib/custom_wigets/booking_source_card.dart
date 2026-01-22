import 'package:flutter/material.dart';

class BookingSourceCard extends StatelessWidget {
  final String status;
  const BookingSourceCard({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.blue.shade500,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(status, style: TextStyle(fontSize: 12, color: Colors.white)),
    );
  }
}
