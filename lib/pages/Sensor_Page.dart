import 'package:flutter/material.dart';

class SensorListPage extends StatelessWidget {
  const SensorListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 👉 mock danh sách sensor
    final sensors = [
      {"_id": "S1", "name": "Nhiệt độ"},
      {"_id": "S2", "name": "Độ ẩm"},
      {"_id": "S3", "name": "Áp suất"},
    ];

    return Scaffold(
      appBar: AppBar(
          title: const Text("Danh sách cảm biến"),
          backgroundColor: Colors.blue, //
      ),
      body: ListView.builder(
        itemCount: sensors.length,
        itemBuilder: (context, index) {
          final sensor = sensors[index];
          return ListTile(
            leading: const Icon(Icons.sensors),
            title: Text(sensor["name"]!),
            subtitle: Text("ID: ${sensor["_id"]}"),
            onTap: () {
              Navigator.pushNamed(
                context,
                "/sensors/detail",
                arguments: sensor["_id"],
              );
            },
          );
        },
      ),
    );
  }
}
