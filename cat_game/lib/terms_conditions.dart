/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras. 
[] TODO: El botón aparece cuando el usuario lee el contenido completo del texto. 
[] TOOD: Funcionalidad del slider. 
[] TODO: Mi código es legible y está bien comentando.
 */

import 'package:cat_game/data/data_avatar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lorem/flutter_lorem.dart';

class TermsConditions extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _TermsConditionsState();
  }
}

class _TermsConditionsState extends State<TermsConditions> {
  double _slider = 0;
  final String _terms = lorem(paragraphs: 3, words: 300);
  final ScrollController _controller = ScrollController();
  bool _leido = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_controller.hasClients) return;

    final maxScroll = _controller.position.maxScrollExtent;
    final currentScroll = _controller.offset;

    final estaAbajo = maxScroll > 0 && currentScroll >= (maxScroll - 20);

    if (estaAbajo != _leido) {
      setState(() {
        _leido = estaAbajo;
      });
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Terminos y condiciones"),
        actions: [
          if (_leido)
            IconButton(
              onPressed: () => Navigator.pushNamed(context, "/avatar", arguments: _slider ),
              icon: Icon(Icons.radar, color: Color.fromRGBO(239, 56, 103, 1)),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: SingleChildScrollView(
                controller: _controller,
                child: Text(_terms),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(child: Icon(Icons.group, size: 40)),
                  Expanded(
                    flex: 5,
                    child: Slider(
                      value: _slider,
                      onChanged: (value) {
                        setState(() {
                          _slider = value;
                        });
                      },
                      divisions: DataAvatar.rawData.length,
                      label: _slider.round().toString(),
                      activeColor: Color.fromRGBO(14, 83, 77, 1),
                      inactiveColor: Color.fromRGBO(176, 37, 77, 1),
                      min: 0,
                      max: DataAvatar.rawData.length.toDouble(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
