import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'result_dialog.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  Uint8List? imageBytes;
  bool loading = false;

  final String apiUrl = "http://192.168.1.38:8000/scan"; // ⭐ สำคัญมาก

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      imageBytes = await file.readAsBytes();
      setState(() {});
    }
  }

  Future<void> scanImage() async {
    if (imageBytes == null) return;

    setState(() => loading = true);

    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse(apiUrl),
      );

      request.files.add(
        http.MultipartFile.fromBytes(
          'file',
          imageBytes!,
          filename: 'xray.jpg',
        ),
      );

      final response = await request.send();
      final body = await response.stream.bytesToString();
      final result = jsonDecode(body);

      setState(() => loading = false);

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => ResultDialog(result: result),
      );
    } catch (e) {
      setState(() => loading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("เชื่อมต่อ AI ไม่สำเร็จ กรุณาลองใหม่"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),
      appBar: AppBar(
        title: const Text("Lung Scan"),
        backgroundColor: const Color(0xFF203A43),
      ),
      body: Center(
        child: Card(
          elevation: 15,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.health_and_safety,
                    size: 70, color: Colors.redAccent),
                const SizedBox(height: 10),
                const Text(
                  "สแกนปอดจากภาพ X-ray",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  "ระบบประเมินความเสี่ยงเบื้องต้น\nไม่ใช้แทนแพทย์",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 20),

                if (imageBytes != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.memory(imageBytes!, height: 180),
                  ),

                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: pickImage,
                  icon: const Icon(Icons.image),
                  label: const Text("เลือกรูป X-ray"),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: loading ? null : scanImage,
                  icon: const Icon(Icons.search),
                  label: Text(
                    loading ? "กำลังวิเคราะห์..." : "เริ่มสแกน",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
