import 'package:cat_game/data/data_avatar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lorem/flutter_lorem.dart';

/// Pantalla de términos y condiciones donde el usuario debe desplazarse
/// hasta el final del texto y seleccionar el número de jugadores con el slider.
class TermsConditions extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _TermsConditionsState();
  }
}

class _TermsConditionsState extends State<TermsConditions> {
  // Valor actual del slider para elegir el número de jugadores.
  double _slider = 0;
  // Texto generado mediante flutter_lorem para los términos y condiciones.
  final String _terms = lorem(paragraphs: 3, words: 300);
  // Controlador para detectar cuándo el usuario llega al final del texto.
  final ScrollController _controller = ScrollController();
  // Indica si el usuario ha hecho scroll hasta la parte inferior.
  bool _leido = false;

  @override
  void initState() {
    super.initState();
    // Registra el listener para actualizar _leido al desplazarse.
    _controller.addListener(_onScroll);
  }

  // Comprueba si el scroll ha alcanzado el final del contenido.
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
    // Limpia el listener y libera el controlador al destruir el estado.
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Cabecera con el título y el botón de avanzar visible al leer el texto.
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
            // Área desplazable con el texto de términos y condiciones.
            Expanded(
              flex: 2,
              child: SingleChildScrollView(
                controller: _controller,
                child: Text(_terms),
              ),
            ),
            // Fila inferior con el icono y el slider para seleccionar jugadores.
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