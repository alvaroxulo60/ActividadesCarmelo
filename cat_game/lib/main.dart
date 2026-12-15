import 'package:cat_game/data/data.dart';
import 'package:cat_game/glass_tile_game.dart';
import 'package:cat_game/home.dart';
import 'package:cat_game/opponents.dart';
import 'package:cat_game/select_avatar.dart';
import 'package:cat_game/terms_conditions.dart';
import 'package:cat_game/winner.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromRGBO(136, 32, 67, 1),
          centerTitle: true,
          foregroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 25),
          actionsIconTheme: const IconThemeData(color: Colors.white),
        ),
        scaffoldBackgroundColor: Colors.grey[300],
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: Colors.black,
          selectionColor: Colors.black26,
          selectionHandleColor: Colors.black,
        ),
        inputDecorationTheme: InputDecorationTheme(
          floatingLabelStyle: TextStyle(color: Colors.black),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(2)),
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
        ),
      ),
      initialRoute: "/",
      onGenerateRoute: (settings) {
        if (settings.name == "/") {
          return MaterialPageRoute(builder: (context) => Home());
        }
        if (settings.name == "/terms") {
          return MaterialPageRoute(builder: (context) => TermsConditions());
        }
        if(settings.name == "/avatar"){
          final double _players = settings.arguments as double;
          return MaterialPageRoute(builder: (context) => SelectAvatar(players: _players),);
        }
        if(settings.name == "/opponents"){
          final Data _players = settings.arguments as Data;
          return MaterialPageRoute(builder: (context) => Opponents(data: _players,),);
        }
        if(settings.name == "/game"){
          final Data _data = settings.arguments as Data;
          return MaterialPageRoute(builder: (context) => GlassBridge(data: _data, opponents: _data.opponents),);
        }
        if(settings.name == "/winner"){
          return MaterialPageRoute(builder: (context) => Winner(),);
        }

        return MaterialPageRoute(builder: (context) => Home(),);
      },
    );
  }
}
