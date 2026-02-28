import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tugasakhir/app/modules/home/view.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final box = GetStorage();

  void _login() {
    final storedEmail = box.read('email') ?? '';
    final storedPassword = box.read('password') ?? '';
    final inputEmail = _emailCtrl.text.trim();
    final inputPassword = _passwordCtrl.text.trim();

    if (inputEmail == storedEmail && inputPassword == storedPassword) {
      box.write('isLogged', true);

      Get.snackbar('Berhasil', 'Login berhasil',
          backgroundColor: Colors.green.shade100);

      Get.offAll(() => const HomePage());
    } else {
      Get.snackbar('Gagal', 'Email atau password salah',
          backgroundColor: Colors.red.shade100);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _emailCtrl,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: _passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _login,
              child: const Text("Login"),
            ),
            TextButton(
              onPressed: () => Get.toNamed('/register'),
              child: const Text("Belum punya akun? Daftar"),
            )
          ],
        ),
      ),
    );
  }
}