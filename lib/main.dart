import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'state/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ZeroHApp());
}

class ZeroHApp extends StatefulWidget {
  const ZeroHApp({super.key});
  @override
  State<ZeroHApp> createState() => _ZeroHAppState();
}

class _ZeroHAppState extends State<ZeroHApp> {
  final state = AppState();
  @override
  Widget build(BuildContext context) => AppStateScope(
    state: state,
    child: MaterialApp(
      title: 'ZeroH AutoSoft',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087F8C), brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFF4F7F8),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFF4F7F8), surfaceTintColor: Colors.transparent),
        cardTheme: CardThemeData(color: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
        inputDecorationTheme: InputDecorationTheme(
          filled: true, fillColor: const Color(0xFFF2F5F6),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide.none),
        ),
      ),
      home: const DashboardScreen(),
    ),
  );
}
