import 'package:flutter/material.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:turfupp_admin/custom_wigets/booking_source_card.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        // decoration: BoxDecoration(
        //   borderRadius: BorderRadius.circular(15),
        //   color: Colors.grey[900],
        // ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: DataTable2(
            columnSpacing: 12,
            horizontalMargin: 22,
            minWidth: 900,
            columns: const [
              DataColumn2(
                label: Text('Turf Name', style: TextStyle(color: Colors.white)),
                size: ColumnSize.L,
              ),
              DataColumn2(
                label: Text(
                  'Booking ID',
                  style: TextStyle(color: Colors.white),
                ),
                size: ColumnSize.M,
              ),
              DataColumn2(
                label: Text('Slot Time', style: TextStyle(color: Colors.white)),
                size: ColumnSize.M,
              ),
              DataColumn2(
                label: Text('User ID', style: TextStyle(color: Colors.white)),
                size: ColumnSize.M,
              ),
              DataColumn2(
                label: Text(
                  'Booking Source',
                  style: TextStyle(color: Colors.white),
                ),
                size: ColumnSize.S,
              ),
              DataColumn2(
                label: Text(
                  'Payment Status',
                  style: TextStyle(color: Colors.white),
                ),
                size: ColumnSize.S,
              ),
              DataColumn2(
                label: Text('Actions', style: TextStyle(color: Colors.white)),
                size: ColumnSize.S,
                numeric: true,
              ),
            ],
            rows: [
              DataRow(
                cells: [
                  const DataCell(
                    Text(
                      'Green Valley Sports Arena',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  const DataCell(
                    Text('BK001', style: TextStyle(color: Colors.grey)),
                  ),
                  const DataCell(
                    Text(
                      '09:00 AM - 10:00 AM',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  const DataCell(
                    Text('USR12345', style: TextStyle(color: Colors.grey)),
                  ),
                  DataCell(BookingSourceCard(status: 'Online')),
                  DataCell(
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.shade500,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'Paid',
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ),
                  ),
                  DataCell(
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.remove_red_eye_outlined,
                            color: Colors.blue,
                            size: 20,
                          ),
                        ),

                        SizedBox(width: 8),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.more_horiz_outlined,
                            color: Colors.green,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
