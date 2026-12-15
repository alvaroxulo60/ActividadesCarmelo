import 'dart:math';

import 'package:cat_game/data/avatar.dart';
import 'package:cat_game/data/data.dart';
import 'package:flutter/material.dart';

/// Pantalla del minijuego de los cristales con 8 filas de 2 cristales cada una.
/// El jugador avanza fila a fila: acertar un cristal sólido permite avanzar;
/// pisar un cristal frágil lo vuelve blanco, resta una vida y devuelve al inicio.
class GlassBridge extends StatefulWidget {
  final Data data;
  final List<Avatar> opponents;

  const GlassBridge({
    super.key,
    required this.data,
    this.opponents = const [],
  });

  @override
  State<GlassBridge> createState() => _GlassBridgeState();
}

class _GlassBridgeState extends State<GlassBridge> {
  static const int _totalRows = 8;
  static const int _columnsPerRow = 2;

  final Random _random = Random();

  // Guarda qué columna (0 o 1) es frágil en cada una de las 8 filas
  late final List<int> _fragileColumnPerRow;

  // Almacena las coordenadas ("fila-columna") de los cristales frágiles ya rotos
  final Set<String> _brokenGlasses = <String>{};

  // Fila actual donde le corresponde saltar al jugador (0 = primera fila)
  int _currentRow = 0;

  // Vidas o intentos restantes del jugador
  late int _remainingAttempts;

  bool _isGameOver = false;
  bool _hasWon = false;
  late int _playerId;

  @override
  void initState() {
    super.initState();
    _playerId = widget.data.id ?? 1;
    _initGame();
  }

  /// Configura aleatoriamente el cristal frágil por fila y calcula las vidas iniciales
  /// entre 1 y el total de oponentes seleccionados.
  void _initGame() {
    _fragileColumnPerRow = List<int>.generate(
      _totalRows,
          (_) => _random.nextInt(_columnsPerRow),
    );

    final int rivalsCount =
    widget.opponents.isNotEmpty ? widget.opponents.length : 1;
    _remainingAttempts = 1 + _random.nextInt(rivalsCount);

    _currentRow = 0;
    _brokenGlasses.clear();
    _isGameOver = false;
    _hasWon = false;
  }

  /// Genera una clave única para identificar un cristal por fila y columna.
  String _glassKey(int row, int col) => '$row-$col';

  /// Evalúa el salto del jugador sobre un cristal concreto.
  void _onGlassPressed(int row, int col) {
    if (_isGameOver || _hasWon) return;

    // Impide saltar a filas distintas de la fila activa actual
    if (row != _currentRow) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              'Debes saltar en la fila ${_currentRow + 1} (resaltada en rojo).',
            ),
          ),
        );
      return;
    }

    final bool isFragile = _fragileColumnPerRow[row] == col;

    if (isFragile) {
      // Si el cristal es frágil: se marca en blanco, se resta 1 vida y se vuelve al inicio
      setState(() {
        _brokenGlasses.add(_glassKey(row, col));
        _remainingAttempts--;
        _currentRow = 0;

        if (_remainingAttempts <= 0) {
          _remainingAttempts = 0;
          _isGameOver = true;
        }
      });
    } else {
      // Si el cristal es sólido: pasa a la siguiente fila o gana si completó la 8.ª
      if (_currentRow + 1 >= _totalRows) {
        setState(() {
          _hasWon = true;
        });
        _navigateToWinner();
      } else {
        setState(() {
          _currentRow++;
        });
      }
    }
  }

  /// Navega a la pantalla de victoria tras completarse la última fila.
  void _navigateToWinner() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.pushNamed(context, '/winner');
    });
  }

  /// Devuelve blanco si el cristal frágil ya fue pisado, o gris base en caso contrario.
  Color _glassBackgroundColor(int row, int col) {
    if (_brokenGlasses.contains(_glassKey(row, col))) {
      return Colors.white;
    }
    return Colors.grey[500] ?? Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    // Calcula el ancho de cada cristal descontando los 50 px de margen lateral a cada lado
    final double usableWidth = max(180.0, screenSize.width - 100.0);
    final double glassWidth =
    ((usableWidth - 24) / _columnsPerRow).clamp(70.0, 180.0);

    // Calcula el alto adaptable de cada cristal según el alto de la pantalla
    final double availableBoardHeight = max(240.0, screenSize.height - 230.0);
    final double glassHeight =
    (availableBoardHeight / _totalRows - 8).clamp(32.0, 62.0);

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: const Text('Glass Tile games'),
      ),
      body: Column(
        children: [
          // Cuadrícula de 8 filas x 2 cristales con margen lateral de 50 px
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(_totalRows, (rowIndex) {
                  final bool isActiveRow = !_isGameOver && rowIndex == _currentRow;

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(_columnsPerRow, (colIndex) {
                      return SizedBox(
                        width: glassWidth,
                        height: glassHeight,
                        child: TextButton(
                          onPressed: _isGameOver
                              ? null
                              : () => _onGlassPressed(rowIndex, colIndex),
                          style: TextButton.styleFrom(
                            backgroundColor:
                            _glassBackgroundColor(rowIndex, colIndex),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(2),
                              side: BorderSide(
                                color: isActiveRow ? Colors.red : Colors.black87,
                                width: isActiveRow ? 2.5 : 1.5,
                              ),
                            ),
                          ),
                          child: const SizedBox.shrink(),
                        ),
                      );
                    }),
                  );
                }),
              ),
            ),
          ),

          // Pie con el avatar del jugador y las vidas restantes (o "Looser" en rojo al perder)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 56,
                  height: 56,
                  child: Image.asset('assets/avatars/avatar_$_playerId.png'),
                ),
                const SizedBox(width: 12),
                Text(
                  _isGameOver ? 'Looser' : '$_remainingAttempts',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: _isGameOver ? Colors.red : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}