import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';

class ManagementFee extends StatelessWidget {
  final String searchQuery;

  const ManagementFee({super.key, required this.searchQuery});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> allRows = [
      {
        'turfName': 'Green Valley Sports Arena',
        'ownerName': 'Rahul Kumar',
        'monthlyFee': '₹500',
        'status': 'Paid',
        'lastPaid': '02 Jul 2026',
        'nextDue': '02 Aug 2026',
      },
      // Add more rows here as your data grows
    ];

    final filteredRows = searchQuery.isEmpty
        ? allRows
        : allRows.where((row) {
            final query = searchQuery.toLowerCase();
            return row['turfName'].toLowerCase().contains(query) ||
                row['ownerName'].toLowerCase().contains(query);
          }).toList();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: DataTable2(
            columnSpacing: 12,
            horizontalMargin: 18,
            minWidth: 1000,
            columns: const [
              DataColumn2(
                label: Text('Turf Name', style: TextStyle(color: Colors.white)),
                size: ColumnSize.L,
              ),
              DataColumn2(
                label: Text(
                  'Owner Name',
                  style: TextStyle(color: Colors.white),
                ),
                size: ColumnSize.L,
              ),
              DataColumn2(
                label: Text(
                  'Monthly Fee',
                  style: TextStyle(color: Colors.white),
                ),
                size: ColumnSize.S,
              ),
              DataColumn2(
                label: Text('Status', style: TextStyle(color: Colors.white)),
                size: ColumnSize.S,
              ),
              DataColumn2(
                label: Text('Last Paid', style: TextStyle(color: Colors.white)),
                size: ColumnSize.M,
              ),
              DataColumn2(
                label: Text('Next Due', style: TextStyle(color: Colors.white)),
                size: ColumnSize.M,
              ),
              DataColumn2(
                label: Text('Actions', style: TextStyle(color: Colors.white)),
                numeric: true,
                size: ColumnSize.S,
              ),
            ],
            rows: filteredRows.map((row) {
              return DataRow(
                cells: [
                  DataCell(
                    Text(
                      row['turfName'],
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                  DataCell(
                    Text(
                      row['ownerName'],
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                  DataCell(
                    Text(
                      row['monthlyFee'],
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                  DataCell(
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: row['status'] == 'Paid'
                            ? Colors.green.shade600
                            : Colors.red.shade600,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        row['status'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      row['lastPaid'],
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                  DataCell(
                    Text(
                      row['nextDue'],
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                  DataCell(
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.history,
                            color: Colors.blue,
                            size: 20,
                          ),
                          tooltip: 'Payment History',
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.payment,
                            color: Colors.green,
                            size: 20,
                          ),
                          tooltip: 'Mark as Paid',
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.more_horiz_outlined,
                            color: Colors.orange,
                            size: 20,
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
    );
  }
}
