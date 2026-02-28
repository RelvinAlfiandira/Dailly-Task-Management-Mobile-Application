import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugasakhir/app/data/services/storage/premium_service.dart';

class PremiumPage extends StatelessWidget {
  const PremiumPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Premium Settings')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await PremiumService.setPremium(true);
            Get.snackbar('Premium Aktif', 'Sekarang kamu adalah pengguna premium!');
          },
          child: const Text('Aktifkan Premium'),
        ),
      ),
    );
  }
}
