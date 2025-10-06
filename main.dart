import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url:
        'https://fodphigndjrucdwlcyva.supabase.co', // Replace with your Supabase URL
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZvZHBoaWduZGpydWNkd2xjeXZhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk0OTk4OTksImV4cCI6MjA3NTA3NTg5OX0.IQ5k4mUCxb4bBrp7hatvZ5TUGqea0Aq5KcpXkXGoJVQ', // Replace with your Supabase anon key
  );

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginScreen(), // start with login screen
    );
  }
}
