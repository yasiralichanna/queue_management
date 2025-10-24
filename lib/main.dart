import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:path_provider/path_provider.dart';

import 'package:queue_management/models/queue.dart';
import 'package:queue_management/models/user.dart';
import 'package:queue_management/providers/queue_provider.dart';
import 'package:queue_management/screens/home_screen.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final appDocumentDirectory = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocumentDirectory.path);

  Hive.registerAdapter(QueueAdapter());
  Hive.registerAdapter(UserAdapter());

  await Hive.openBox<Queue>('queues');
  await Hive.box<Queue>('queues').clear(); // Clear old data for debugging

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => QueueProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Queue Management',
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0D0D2B),
          primaryColor: const Color(0xFF30E8BF),
          fontFamily: GoogleFonts.exo().fontFamily,
          appBarTheme: AppBarTheme(
            backgroundColor: const Color(0xFF0D0D2B),
            elevation: 0,
            titleTextStyle: GoogleFonts.orbitron(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF30E8BF),
            ),
          ),
          textTheme: TextTheme(
            bodyLarge: TextStyle(color: Colors.white.withOpacity(0.8)),
            bodyMedium: TextStyle(color: Colors.white.withOpacity(0.6)),
            titleLarge: GoogleFonts.orbitron(color: const Color(0xFF30E8BF)),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF30E8BF),
              foregroundColor: const Color(0xFF0D0D2B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          cardTheme: CardThemeData(
            color: const Color(0xFF1A1A3A).withOpacity(0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color(0xFF1A1A3A).withOpacity(0.5),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            labelStyle: const TextStyle(color: Color(0xFF30E8BF)),
          ), colorScheme: const ColorScheme.dark(
            primary: Color(0xFF30E8BF),
            secondary: Color(0xFFFF00FF),
            surface: Color(0xFF1A1A3A),
          ).copyWith(surface: const Color(0xFF0D0D2B)),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}