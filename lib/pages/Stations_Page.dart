import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class StationsPage extends StatefulWidget {
  const StationsPage({super.key});

  @override
  State<StationsPage> createState() => _StationsPageState();
}

class _StationsPageState extends State<StationsPage> {
  List<dynamic> stations = [];
  bool loading = true;
  Map<String, dynamic>? editingStation;

  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchStations();
  }

  Future<void> fetchStations() async {
    try {
      final res = await http.get(Uri.parse("http://localhost:3000/stations"));
      if (res.statusCode == 200) {
        setState(() {
          stations = json.decode(res.body);
          loading = false;
        });
      }
    } catch (e) {
      debugPrint("Lỗi tải danh sách trạm: $e");
      setState(() => loading = false);
    }
  }

  Future<void> handleSubmit() async {
    final formData = {
      "name": _nameController.text,
      "location": _locationController.text,
      "description": _descriptionController.text,
    };

    try {
      if (editingStation != null) {
        // 👉 update
        await http.put(
          Uri.parse("http://localhost:3000/stations/${editingStation!["_id"]}"),
          headers: {"Content-Type": "application/json"},
          body: json.encode(formData),
        );
      } else {
        // 👉 create
        await http.post(
          Uri.parse("http://localhost:3000/stations"),
          headers: {"Content-Type": "application/json"},
          body: json.encode(formData),
        );
      }
      Navigator.pop(context);
      fetchStations();
    } catch (e) {
      debugPrint("Lỗi lưu trạm: $e");
    }
  }

  void handleEdit(Map<String, dynamic> station) {
    setState(() {
      editingStation = station;
      _nameController.text = station["name"];
      _locationController.text = station["location"];
      _descriptionController.text = station["description"] ?? "";
    });
    showStationDialog();
  }

  Future<void> handleDelete(String id) async {
    final confirm = await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Xác nhận"),
        content: const Text("Bạn có chắc muốn xóa trạm này?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text("Hủy")),
          ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text("Xóa")),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await http.delete(Uri.parse("http://localhost:3000/stations/$id"));
        fetchStations();
      } catch (e) {
        debugPrint("Lỗi xóa trạm: $e");
      }
    }
  }

  Color getStatusColor(String? status) {
    switch (status) {
      case "active":
        return Colors.green;
      case "inactive":
        return Colors.grey;
      case "maintenance":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  void showStationDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(editingStation != null ? "Sửa trạm" : "Thêm trạm mới"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Tên trạm")),
            TextField(controller: _locationController, decoration: const InputDecoration(labelText: "Vị trí")),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: "Mô tả"),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Hủy")),
          ElevatedButton(
              onPressed: handleSubmit,
              child: Text(editingStation != null ? "Cập nhật" : "Thêm")),
        ],
      ),
    ).then((_) {
      setState(() {
        editingStation = null;
        _nameController.clear();
        _locationController.clear();
        _descriptionController.clear();
      });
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
        title: const Text("Quản lý Trạm"),
        backgroundColor: Colors.blue, //
        actions: [
          IconButton(
            onPressed: () {
              editingStation = null;
              _nameController.clear();
              _locationController.clear();
              _descriptionController.clear();
              showStationDialog();
            },
            icon: const Icon(Icons.add),
          )
        ],
      ),
      body: stations.isEmpty
          ? const Center(child: Text("Chưa có trạm nào"))
          : GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.3),
        itemCount: stations.length,
        itemBuilder: (context, i) {
          final station = stations[i];
          return Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.blue),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(station["name"],
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            Text(station["location"],
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                      Chip(
                        label: Text(station["status"] ?? "active"),
                        backgroundColor:
                        getStatusColor(station["status"]).withOpacity(0.2),
                        labelStyle: TextStyle(
                            color: getStatusColor(station["status"])),
                      ),
                    ],
                  ),
                  if ((station["description"] ?? "").isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(station["description"],
                          style: const TextStyle(fontSize: 12)),
                    ),
                  const Spacer(),
                  Row(
                    children: [
                      IconButton(
                          onPressed: () => handleEdit(station),
                          icon: const Icon(Icons.edit, color: Colors.orange)),
                      IconButton(
                          onPressed: () => handleDelete(station["_id"]),
                          icon: const Icon(Icons.delete, color: Colors.red)),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
