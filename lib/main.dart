import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    await Firebase.initializeApp();
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تطبيق مفضلاتي',
      debugShowCheckedModeBanner: false,
      theme: _buildAppTheme(),
      // استدعاء شاشة تسجيل الدخول بدون const وبدون أخطاء
      home: LoginScreen(),
    );
  }

  ThemeData _buildAppTheme() {
    const Color primaryColor    = Color(0xFF4F6AF0);
    const Color secondaryColor  = Color(0xFF7C8CF8);
    const Color surfaceColor    = Color(0xFFF8F9FF);
    const Color onSurfaceColor  = Color(0xFF1A1C2E);
    const Color fillColor       = Color(0xFFEEF0FB);

    final colorScheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
    ).copyWith(
      primary:          primaryColor,
      secondary:        secondaryColor,
      surface:          surfaceColor,
      onSurface:        onSurfaceColor,
      primaryContainer: const Color(0xFFDDE1FF),
      onPrimary:        Colors.white,
    );

    const textTheme = TextTheme(
      displayLarge:  TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: onSurfaceColor),
      displayMedium: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: onSurfaceColor),
      headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: onSurfaceColor),
      headlineMedium:TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: onSurfaceColor),
      titleLarge:    TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: onSurfaceColor),
      bodyLarge:     TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: onSurfaceColor),
      bodyMedium:    TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Color(0xFF4A4D6A)),
    );

    const inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
      borderSide: BorderSide.none,
    );

    return ThemeData(
      useMaterial3:           true,
      colorScheme:            colorScheme,
      textTheme:              textTheme,
      scaffoldBackgroundColor: surfaceColor,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fillColor,
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: primaryColor, width: 1.8),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}