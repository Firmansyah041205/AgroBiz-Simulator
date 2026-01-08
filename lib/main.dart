import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:agrobiz_simulator/models/simulation_provider.dart';
import 'package:agrobiz_simulator/screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SimulationProvider()),
      ],
      child: const AgroBizApp(),
    ),
  );
}

class AgroBizApp extends StatelessWidget {
  const AgroBizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgroBiz Simulator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF5F9F6),
        useMaterial3: true,
        textTheme: GoogleFonts.interTextTheme(),
      ),
      home: HomeScreen(),
    );
  }
}
