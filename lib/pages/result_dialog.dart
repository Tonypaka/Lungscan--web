import 'package:flutter/material.dart';
import 'dart:io';

class ResultDialog extends StatelessWidget {
  final Map<String, dynamic> result;
  const ResultDialog({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final stage = result['stage'];
    final confidence = (result['confidence'] * 100).toStringAsFixed(1);

    Color stageColor;
    if (stage == "ไม่พบมะเร็ง") {
      stageColor = Colors.green;
    } else if (stage.contains("ระยะที่ 1")) {
      stageColor = Colors.lightGreen;
    } else if (stage.contains("ระยะที่ 2")) {
      stageColor = Colors.orange;
    } else {
      stageColor = Colors.red;
    }

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text("ผลการวิเคราะห์"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.analytics, size: 60, color: stageColor),
          const SizedBox(height: 10),
          Text(
            stage,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: stageColor,
            ),
          ),
          const SizedBox(height: 10),
          Text("ความมั่นใจ $confidence%"),
          const SizedBox(height: 15),
          const Text(
            "⚠️ เป็นการประเมินโดย AI\nไม่สามารถใช้แทนแพทย์ได้",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
      actionsAlignment: MainAxisAlignment.spaceBetween,
      actions: [
        TextButton.icon(
          onPressed: () {
            Navigator.pop(context); // ปิด dialog → กลับไปสแกน
          },
          icon: const Icon(Icons.refresh),
          label: const Text("สแกนใหม่"),
        ),
        TextButton.icon(
          onPressed: () {
            exit(0); // ❌ ปิดแอป (มือถือ/desktop)
          },
          icon: const Icon(Icons.close),
          label: const Text("ปิดแอป"),
        ),
      ],
    );
  }
}
