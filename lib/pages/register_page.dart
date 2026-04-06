import 'package:flutter/material.dart';
import '../services/mock_auth.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("สมัครสมาชิก")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: "Email")),
            TextField(controller: passCtrl, decoration: const InputDecoration(labelText: "Password"), obscureText: true),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                MockAuth.register(emailCtrl.text, passCtrl.text);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("สมัครสมาชิกสำเร็จ")),
                );
                Navigator.pop(context);
              },
              child: const Text("สมัครสมาชิก"),
            )
          ],
        ),
      ),
    );
  }
}
