

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/trip_provider.dart';

class MyTripsScreen extends StatelessWidget {
  const MyTripsScreen({super.key});

  String _formatDate(String date) {
    final value = DateTime.parse(date);
    return '${value.day}/${value.month}/${value.year}';
  }

  Future<void> _addTrip(BuildContext context) async {
    final destinationController = TextEditingController();
    final notesController = TextEditingController();

    DateTime? startDate;
    DateTime? endDate;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add a trip'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: destinationController,
                      decoration: const InputDecoration(
                        labelText: 'Destination',
                        prefixIcon: Icon(Icons.location_on),
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2035),
                        );

                        if (date != null) {
                          setDialogState(() => startDate = date);
                        }
                      },
                      child: Text(
                        startDate == null
                            ? 'Choose departure date'
                            : 'Departure: ${_formatDate(startDate!.toIso8601String())}',
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: startDate ?? DateTime.now(),
                          firstDate: startDate ?? DateTime.now(),
                          lastDate: DateTime(2035),
                        );

                        if (date != null) {
                          setDialogState(() => endDate = date);
                        }
                      },
                      child: Text(
                        endDate == null
                            ? 'Choose return date'
                            : 'Return: ${_formatDate(endDate!.toIso8601String())}',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: notesController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Notes',
                        prefixIcon: Icon(Icons.notes),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final destination =
                        destinationController.text.trim();

                    if (destination.isEmpty ||
                        startDate == null ||
                        endDate == null ||
                        endDate!.isBefore(startDate!)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Enter a destination and valid dates.',
                          ),
                        ),
                      );
                      return;
                    }

                    await context.read<TripProvider>().addTrip({
                      'destination': destination,
                      'startDate': startDate!.toIso8601String(),
                      'endDate': endDate!.toIso8601String(),
                      'notes': notesController.text.trim(),
                    });

                    if (dialogContext.mounted) {
                      Navigator.pop(dialogContext);
                    }
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );

    destinationController.dispose();
    notesController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tripProvider = context.watch<TripProvider>();
    final trips = tripProvider.trips;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Trips'),
        centerTitle: true,
      ),
      body: trips.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.flight_takeoff, size: 70),
                  SizedBox(height: 16),
                  Text(
                    'No trips yet!',
                    style: TextStyle(fontSize: 20),
                  ),
                  Text('Add your first trip.'),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: trips.length,
              itemBuilder: (context, index) {
                final trip = trips[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.flight, size: 35),
                    title: Text(
                      trip['destination'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        Text(
                          '${_formatDate(trip['startDate'])} - ${_formatDate(trip['endDate'])}',
                        ),
                        if ((trip['notes'] as String).isNotEmpty)
                          Text('Notes: ${trip['notes']}'),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        context.read<TripProvider>().deleteTrip(index);
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addTrip(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
