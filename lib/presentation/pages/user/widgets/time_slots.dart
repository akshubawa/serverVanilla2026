

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
class TimeSlotsList extends StatelessWidget {
  final List<Map<String, dynamic>> timeSlots;
  

  const TimeSlotsList({super.key, required this.timeSlots});

  String formatTimestamp(dynamic timestamp) {
    if (timestamp == null) return "N/A";

    if (timestamp is Timestamp) {
      return DateFormat('MMM d, yyyy - hh:mm a').format(timestamp.toDate());
    } else if (timestamp is DateTime) {
      return DateFormat('MMM d, yyyy - hh:mm a').format(timestamp);
    } else {
      return "Invalid Date";
    }
  }

  Future<void> deleteTimeSlot(String slotId) async {
    try {
      String userId  = FirebaseAuth.instance.currentUser!.uid;
      await FirebaseFirestore.instance
          .collection('userTimeSlots')
          .doc(userId)
          .collection('timeSlots')
          .doc(slotId)
          .delete();

      
    } catch (e) {
      print("Error deleting time slot: $e");
      
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> sortedSlots = List.from(timeSlots);
    sortedSlots.sort((a, b) {
      DateTime startA = (a['available_start_time'] is Timestamp)
          ? a['available_start_time'].toDate()
          : a['available_start_time'] ?? DateTime(2100);

      DateTime startB = (b['available_start_time'] is Timestamp)
          ? b['available_start_time'].toDate()
          : b['available_start_time'] ?? DateTime(2100);

      return startA.compareTo(startB);
    });

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView.builder(
        itemCount: sortedSlots.length,
        itemBuilder: (context, index) {
          final slot = sortedSlots[index];
          final isBooked = slot['booked_status'] ?? false;
          final slotId = slot['slot_id'];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: isBooked
                ? Colors.redAccent.withOpacity(0.4)
                : Colors.greenAccent.withOpacity(0.4),
            child: ListTile(
              leading: Icon(
                isBooked ? Icons.lock : Icons.access_time,
                color: isBooked ? Colors.red : Colors.green,
              ),
              title: Text(
                isBooked ? "Booked Slot" : "Available Slot",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isBooked ? Colors.red : Colors.green,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Start: ${formatTimestamp(slot['available_start_time'])}",style: TextStyle(color: Colors.white),),
                  Text("End: ${formatTimestamp(slot['available_end_time'])}",style: TextStyle(color: Colors.white),),
                  if (isBooked) ...[
                    const SizedBox(height: 4),
                    Text("Booked By: ${slot['booked_email']}",style: TextStyle(color: Colors.white),),
                    Text("Booked On: ${formatTimestamp(slot['booked_timestamp'])}",style: TextStyle(color: Colors.white),),
                  ],
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isBooked)
                    const Icon(Icons.check_circle, color: Colors.green),
                  if (isBooked)
                    const Icon(Icons.cancel, color: Colors.red),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () async {
                      bool confirmDelete = await showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Confirm Delete"),
                          content: const Text("Are you sure you want to delete this time slot?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text("Cancel"),
                            ),
                            ElevatedButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text("Delete"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.redAccent,
                              ),
                            ),
                          ],
                        ),
                      );

                      if (confirmDelete == true) {
                        await deleteTimeSlot(slotId);
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
