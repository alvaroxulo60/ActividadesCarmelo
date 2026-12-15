import 'package:cat_game/data/data.dart';
import 'package:cat_game/glass_tile_game.dart';
import 'package:cat_game/home.dart';
import 'package:cat_game/opponents.dart';
import 'package:cat_game/select_avatar.dart';
import 'package:cat_game/terms_conditions.dart';
import 'package:cat_game/winner.dart';
import 'package:flutter/material.dart';

/// Punto de entrada de la aplicación Flutter.
void main() {
  runApp(const MyApp());
}

/// Widget raíz que configura el tema visual y la navegación por rutas de la app.
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Tema global: AppBar granate con título centrado, fondo gris claro y bordes en negro
      theme: ThemeData(
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromRGBO(136, 32, 67, 1),
          centerTitle: true,
          foregroundColor: Colors.white,
          iconTheme: const IconThemeData(color: Colors.white),
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 25),
          actionsIconTheme: const IconThemeData(color: Colors.white),
        ),
        scaffoldBackgroundColor: Colors.grey[300],
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Colors.black,
          selectionColor: Colors.black26,
          selectionHandleColor: Colors.black,
        ),
        inputDecorationTheme: const InputDecorationTheme(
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
      // Resuelve las rutas nombradas y extrae los argumentos requeridos por cada pantalla
      onGenerateRoute: (settings) {
        if (settings.name == "/") {
          return MaterialPageRoute(builder: (context) => Home());
        }
        if (settings.name == "/terms") {
          return MaterialPageRoute(builder: (context) => TermsConditions());
        }
        if (settings.name == "/avatar") {
          final double players = settings.arguments as double;
          return MaterialPageRoute(
            builder: (context) => SelectAvatar(players: players),
          );
        }
        if (settings.name == "/opponents") {
          final Data players = settings.arguments as Data;
          return MaterialPageRoute(
            builder: (context) => Opponents(data: players),
          );
        }
        if (settings.name == "/game") {
          final Data data = settings.arguments as Data;
          return MaterialPageRoute(
            builder: (context) =>
                GlassBridge(data: data, opponents: data.opponents),
          );
        }
        if (settings.name == "/winner") {
          return MaterialPageRoute(
            builder: (context) => Winner(),
          );
        }

        // Ruta por defecto en caso de navegar a una ruta no reconocida
        return MaterialPageRoute(builder: (context) => Home());
      },
      home: Home(),
    );
  }
}