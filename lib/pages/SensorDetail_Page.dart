import 'package:flutter/material.dart';

class SensorDetailPage extends StatefulWidget {
  final String sensorId;
  const SensorDetailPage({super.key, required this.sensorId});

  @override
  State<SensorDetailPage> createState() => _SensorDetailPageState();
}

class _SensorDetailPageState extends State<SensorDetailPage> {
  bool loading = true;
  Map<String, dynamic>? sensorDetail;

  @override
  void initState() {
    super.initState();
    fetchSensorDetail();
  }

  Future<void> fetchSensorDetail() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      // 👉 mock dữ liệu sensor
      sensorDetail = {
        "_id": widget.sensorId,
        "name": widget.sensorId == "S1"
            ? "Nhiệt độ"
            : widget.sensorId == "S2"
            ? "Độ ẩm"
            : "Áp suất",
        "device": "Device A",
        "status": "active",
        "latestValue": 36.5,
      };
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Sensor: ${sensorDetail!["name"]}"),
        backgroundColor: Colors.blue, //
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Thiết bị: ${sensorDetail!["device"]}",
                style:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("Trạng thái: ${sensorDetail!["status"]}"),
            const SizedBox(height: 8),
            Text("Giá trị gần nhất: ${sensorDetail!["latestValue"]}"),
          ],
        ),
      ),
    );
  }
}
