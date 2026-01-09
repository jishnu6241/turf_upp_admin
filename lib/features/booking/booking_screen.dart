import 'package:flutter/material.dart';
import 'package:data_table_2/data_table_2.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DataTable2(
      columnSpacing: 12,
      horizontalMargin: 12,
      minWidth: 900,
      columns: const [
        DataColumn2(
          label: Text('Turf Name', style: TextStyle(color: Colors.white)),
          size: ColumnSize.L,
        ),
        DataColumn2(label: Text('Booking ID'), size: ColumnSize.M),
        DataColumn2(label: Text('Slot Time'), size: ColumnSize.M),
        DataColumn2(label: Text('User ID'), size: ColumnSize.M),
        DataColumn2(label: Text('Booking Source'), size: ColumnSize.S),
        DataColumn2(label: Text('Payment Status'), size: ColumnSize.S),
      ],
      rows: [
        DataRow(
          cells: [
            const DataCell(Text('Green Valley Sports Arena')),
            const DataCell(Text('BK001')),
            const DataCell(Text('09:00 AM - 10:00 AM')),
            const DataCell(Text('USR12345')),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Online', style: TextStyle(fontSize: 12)),
              ),
            ),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Paid', style: TextStyle(fontSize: 12)),
              ),
            ),
          ],
        ),
        DataRow(
          cells: [
            const DataCell(Text('City Sports Complex')),
            const DataCell(Text('BK002')),
            const DataCell(Text('02:00 PM - 03:00 PM')),
            const DataCell(Text('USR12346')),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Offline', style: TextStyle(fontSize: 12)),
              ),
            ),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Pending', style: TextStyle(fontSize: 12)),
              ),
            ),
          ],
        ),
        DataRow(
          cells: [
            const DataCell(Text('Sunset Turf Ground')),
            const DataCell(Text('BK003')),
            const DataCell(Text('06:00 PM - 07:00 PM')),
            const DataCell(Text('USR12347')),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Online', style: TextStyle(fontSize: 12)),
              ),
            ),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Paid', style: TextStyle(fontSize: 12)),
              ),
            ),
          ],
        ),
        DataRow(
          cells: [
            const DataCell(Text('Champions Football Arena')),
            const DataCell(Text('BK004')),
            const DataCell(Text('04:00 PM - 05:00 PM')),
            const DataCell(Text('USR12348')),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Online', style: TextStyle(fontSize: 12)),
              ),
            ),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Paid', style: TextStyle(fontSize: 12)),
              ),
            ),
          ],
        ),
        DataRow(
          cells: [
            const DataCell(Text('Metro Sports Club')),
            const DataCell(Text('BK005')),
            const DataCell(Text('07:00 AM - 08:00 AM')),
            const DataCell(Text('USR12349')),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Offline', style: TextStyle(fontSize: 12)),
              ),
            ),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Paid', style: TextStyle(fontSize: 12)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
