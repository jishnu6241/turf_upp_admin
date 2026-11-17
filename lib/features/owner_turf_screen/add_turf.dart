import 'package:flutter/material.dart';

class AddTurfDialog extends StatefulWidget {
  const AddTurfDialog({super.key});

  @override
  State<AddTurfDialog> createState() => _AddTurfDialogState();
}

class _AddTurfDialogState extends State<AddTurfDialog> {
  final _formKey = GlobalKey<FormState>();

  final turfNameController = TextEditingController();
  final ownerNameController = TextEditingController();
  final locationController = TextEditingController();
  final priceController = TextEditingController();

  String? selectedSport;
  TimeOfDay? openingTime;
  TimeOfDay? closingTime;

  final List<String> sports = [
    'Football',
    'Cricket',
    'Badminton',
    'Basketball',
    'Tennis',
    'Volleyball',
    'Multi Sports',
  ];

  Future<void> selectTime(bool isOpening) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      setState(() {
        if (isOpening) {
          openingTime = pickedTime;
        } else {
          closingTime = pickedTime;
        }
      });
    }
  }

  @override
  void dispose() {
    turfNameController.dispose();
    ownerNameController.dispose();
    locationController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Add New Turf',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: SizedBox(
        width: 450,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: turfNameController,
                  decoration: const InputDecoration(
                    labelText: 'Turf Name',
                    hintText: 'Enter turf name',
                    prefixIcon: Icon(Icons.sports_soccer),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter turf name'
                      : null,
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: ownerNameController,
                  decoration: const InputDecoration(
                    labelText: 'Owner Name',
                    hintText: 'Enter owner name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter owner name'
                      : null,
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: locationController,
                  decoration: const InputDecoration(
                    labelText: 'Location',
                    hintText: 'Enter turf location',
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter location'
                      : null,
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Price Per Hour',
                    hintText: 'Enter price',
                    prefixIcon: Icon(Icons.currency_rupee),
                    prefixText: '₹ ',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter hourly price';
                    }
                    if (double.tryParse(value) == null ||
                        double.parse(value) <= 0) {
                      return 'Enter a valid price';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  value: selectedSport,
                  decoration: const InputDecoration(
                    labelText: 'Sport Type',
                    prefixIcon: Icon(Icons.sports),
                  ),
                  items: sports.map((sport) {
                    return DropdownMenuItem(value: sport, child: Text(sport));
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedSport = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'Select sport type' : null,
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => selectTime(true),
                        icon: const Icon(Icons.access_time),
                        label: Text(
                          openingTime == null
                              ? 'Opening Time'
                              : openingTime!.format(context),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => selectTime(false),
                        icon: const Icon(Icons.access_time),
                        label: Text(
                          closingTime == null
                              ? 'Closing Time'
                              : closingTime!.format(context),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),

      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),

        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate() &&
                openingTime != null &&
                closingTime != null) {
              final turfData = {
                'turf_name': turfNameController.text.trim(),
                'owner_name': ownerNameController.text.trim(),
                'location': locationController.text.trim(),
                'price_per_hour': double.parse(priceController.text),
                'sport_type': selectedSport,
                'opening_time': openingTime!.format(context),
                'closing_time': closingTime!.format(context),
              };

              debugPrint(turfData.toString());

              Navigator.pop(context, turfData);
            } else if (openingTime == null || closingTime == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Please select opening and closing times'),
                ),
              );
            }
          },
          child: const Text('Add Turf'),
        ),
      ],
    );
  }
}
