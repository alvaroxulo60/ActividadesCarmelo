import 'package:cat_game/home.dart';
import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(
            appBarTheme: AppBarTheme(
              backgroundColor: const Color.fromRGBO(136, 32, 67, 100),
              centerTitle: true,
              titleTextStyle: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: .bold),
              actionsIconTheme: const IconThemeData(color: Colors.white),
            ),
            scaffoldBackgroundColor: Colors.grey[300]),
            home: Home(),
    );
  }
}
