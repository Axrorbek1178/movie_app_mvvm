import 'package:flutter/material.dart';
import 'package:movie_app/view/home_page.dart';
import 'package:movie_app/view_model/main_viewmodel.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => MainViewModel())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Movie App', home: HomePage());
  }
}
