/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Crear y añadir elementos y estilos de un personaje. 
[] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles. 
[] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje. 
[] TODO: Actualizar contador situado en la parte superior derecha. 
[] TODO: Mostrar el mensaje cuando se intenta seleccionar más de los personajes admitidos. 
[] TODO: Mostrar el boton para pasar a la siguiente pantalla. 
[] TODO: Se mantienen los estilos de los elementos seleccionados cuando hacemos scroll. 
[] TODO: Mi código es legible y está bien comentando.
 */


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Opponents extends StatefulWidget{

  final double _players;

  const Opponents({super.key, required this._players});
  @override
  State<StatefulWidget> createState() {
    return _OpponentsState();
  }
}


class _OpponentsState extends State<Opponents>{

  double _players = 0;
  int _contador = 0;

  @override
  void initState() {
    super.initState();
    _players = widget._players;
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Choose yours opponents"),
         actions: [
           Text("$_contador/${_players.round()}")
         ],
      ),
      body: SingleChildScrollView(
        scrollDirection: .horizontal,
        child: Container(),
      ),
    );
  }

}