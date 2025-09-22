import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages

// ignore: depend_on_referenced_packages
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/front_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
 

  await Supabase.initialize(
    url:'https://auihdvyaognwxcbxjnrh.supabase.co',
    anonKey:'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF1aWhkdnlhb2dud3hjYnhqbnJoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTczNTMxMzAsImV4cCI6MjA3MjkyOTEzMH0.HFpk8XeQ9kBaxQvO5fE8tcvUnP4tJZxa_9PEDTT35xA',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DailyBudget',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: const FrontPage(),
    );
  }
}