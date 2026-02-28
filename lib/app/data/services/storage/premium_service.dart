import 'package:get_storage/get_storage.dart';

class PremiumService {
  static Future<void> setPremium(bool value) async {
    final box = GetStorage();
    await box.write('isPremium', value);
  }

  static bool isPremium() {
    final box = GetStorage();
    return box.read('isPremium') ?? false;
  }
}

