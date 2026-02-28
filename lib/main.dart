import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tugasakhir/app/data/services/storage/services.dart';
import 'package:tugasakhir/app/data/providers/task/provider.dart';
import 'package:tugasakhir/app/data/services/storage/repository.dart';
import 'package:tugasakhir/app/modules/home/controller.dart';
import 'package:tugasakhir/app/modules/home/binding.dart';
import 'package:tugasakhir/app/modules/home/view.dart';
import 'package:tugasakhir/app/modules/premium/premium_page.dart';
import 'package:tugasakhir/lr/login_page.dart';
import 'package:tugasakhir/lr/register_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await Get.putAsync(() => StorageService().init());

  // Inisialisasi repository & controller
  final taskProvider = TaskProvider();
  final taskRepository = TaskRepository(taskProvider: taskProvider);
  Get.put(HomeController(taskRepository: taskRepository));

  // Cek status login
  final box = GetStorage();
  final bool isLogged = box.read('isLogged') ?? false;

  runApp(MainApp(isLogged: isLogged));
}

class MainApp extends StatelessWidget {
  final bool isLogged;
  const MainApp({super.key, required this.isLogged});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Listify',
      debugShowCheckedModeBanner: false,
      home: isLogged ? const HomePage() : const LoginPage(),
      initialBinding: HomeBinding(),
      builder: EasyLoading.init(),
      getPages: [
        GetPage(name: '/', page: () => const HomePage()),
        GetPage(name: '/premium', page: () => const PremiumPage()),
        GetPage(name: '/login', page: () => const LoginPage()),
        GetPage(name: '/register', page: () => const RegisterPage()),
      ],
    );
  }
}
