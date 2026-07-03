import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'controllers/admin_auth_controller.dart';
import 'controllers/project_controller.dart';
import 'controllers/settings_controller.dart';
import 'firebase_options.dart';
import 'screens/about_screen.dart';
import 'screens/admin_screen.dart';
import 'screens/home_screen.dart';
import 'screens/project_detail_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  Get.put(ProjectController());
  Get.put(SettingsController());
  Get.put(AdminAuthController());

  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Ali Ahmed — Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const HomeScreen()),
        GetPage(name: '/project/:id', page: () => const ProjectDetailScreen()),
        GetPage(name: '/about', page: () => const AboutScreen()),
        GetPage(name: '/admin', page: () => const AdminScreen()),
      ],
    );
  }
}
