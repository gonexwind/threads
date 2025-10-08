import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/add_thread_provider.dart';
import 'controllers/delete_thread_provider.dart';
import 'controllers/edit_thread_provider.dart';
import 'controllers/get_thread_provider.dart';
import 'views/thread_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GetThreadProvider()),
        ChangeNotifierProvider(create: (_) => AddThreadProvider()),
        ChangeNotifierProvider(create: (_) => DeleteThreadProvider()),
        ChangeNotifierProvider(create: (_) => EditThreadProvider()),
      ],
      child: MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // theme: ThemeData(brightness: Brightness.dark),
      home: ThreadScreen(),
    );
  }
}
