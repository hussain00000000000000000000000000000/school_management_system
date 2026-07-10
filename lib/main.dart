import 'package:flutter/material.dart';
import 'package:bitsdojo_window/bitsdojo_window.dart';
import 'package:school_management_system/screens/dashboard_screen.dart';
import 'package:school_management_system/screens/logo_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());

  doWhenWindowReady(() {
    final win = appWindow;
    win.minSize = const Size(1000, 700);
    win.size = const Size(1280, 800); // 👈 وضع حجم افتراضي أولاً
    win.alignment = Alignment.center;
    win.title = "أعدادية الحرية المهنية المسائية";

    win.show(); // 👈 أولاً اظهر النافذة (مهم جداً في لينكس وأوبونتو)
    win.maximize(); // 👈 ثانياً قم بتكبيرها لملء الشاشة بالكامل بعد الإظهار
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'نظام إدارة المدرسة',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1A237E),
        // 👈 هذا التعديل يضمن أن الصفحات لا تأخذ حواف داخلية غريبة على الديسكتوب
        scaffoldBackgroundColor: const Color(0xFFE9ECF0),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const LogoScreen(),
        '/dashboard': (context) => const DashboardScreen(),
      },
    );
  }
}
