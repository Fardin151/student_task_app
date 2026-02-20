import 'package:flutter/material.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  Map<String, bool> attendance = {};

  String todayDate() {
    final now = DateTime.now();
    return "${now.day}-${now.month}-${now.year}";
  }

  void markAttendance(bool isPresent) {
    setState(() {
      attendance[todayDate()] = isPresent;
    });
  }

  @override
  Widget build(BuildContext context) {
    final today = todayDate();
    final todayStatus = attendance[today];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Today Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Today • $today",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    if (todayStatus != null)
                      Chip(
                        label: Text(
                          todayStatus ? 'Present' : 'Absent',
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor:
                            todayStatus ? Colors.green : Colors.red,
                      )
                    else
                      const Text(
                        "Attendance not marked yet",
                        style: TextStyle(color: Colors.grey),
                      ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () => markAttendance(true),
                            child: const Text('Present'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () => markAttendance(false),
                            child: const Text('Absent'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'History',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: attendance.isEmpty
                  ? const Center(child: Text('No attendance history'))
                  : ListView(
                      children: attendance.entries.map((entry) {
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: entry.value
                                  ? Colors.green.shade100
                                  : Colors.red.shade100,
                              child: Icon(
                                entry.value
                                    ? Icons.check
                                    : Icons.close,
                                color:
                                    entry.value ? Colors.green : Colors.red,
                              ),
                            ),
                            title: Text(entry.key),
                            trailing: Chip(
                              label: Text(
                                entry.value ? 'Present' : 'Absent',
                                style: const TextStyle(color: Colors.white),
                              ),
                              backgroundColor:
                                  entry.value ? Colors.green : Colors.red,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            )
          ],
        ),
      ),
    );
  }
}