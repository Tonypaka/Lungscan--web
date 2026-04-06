import 'dart:math';

class AIService {
  static final List<Map<String, String>> stages = [
    {
      "stage": "ไม่พบมะเร็ง",
      "desc": "ไม่พบสัญญาณของมะเร็งปอด\n\nคำแนะนำ:\n• ดูแลสุขภาพต่อเนื่อง\n• ตรวจสุขภาพประจำปี",
    },
    {
      "stage": "ระยะที่ 1 : ความเสี่ยงต่ำ",
      "desc": "พบความผิดปกติเพียงเล็กน้อย\n\nคำแนะนำ:\n• หลีกเลี่ยงบุหรี่\n• ติดตามอาการ",
    },
    {
      "stage": "ระยะที่ 2 : ความเสี่ยงปานกลาง",
      "desc": "พบจุดต้องเฝ้าระวัง\n\nคำแนะนำ:\n• พบแพทย์\n• ตรวจ CT Scan",
    },
    {
      "stage": "ระยะที่ 3 : ความเสี่ยงสูง",
      "desc": "พบความผิดปกติรุนแรง\n\nคำแนะนำ:\n• พบแพทย์เฉพาะทางทันที",
    },
  ];

  /// 🔮 จำลองผล AI
  static Future<Map<String, String>> analyze() async {
    await Future.delayed(const Duration(seconds: 2));
    return stages[Random().nextInt(stages.length)];
  }
}
