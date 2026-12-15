import 'dart:math';

import 'package:cat_game/data/avatar.dart';
import 'package:cat_game/data/data.dart';
import 'package:flutter/material.dart';

/// Pantalla del minijuego de los cristales (8 filas de 2 cristales).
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

  // Columna (0 o 1) frágil en cada fila
  late final List<int> _fragileColumnPerRow;

  // Cristales frágiles ya pisados (se muestran en blanco)
  final Set<String> _brokenGlasses = <String>{};

  // Fila actual donde debe saltar el jugador (0 = primera fila arriba)
  int _currentRow = 0;

  // Vidas / intentos restantes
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

  /// Inicializa el tablero y calcula los intentos aleatorios entre 1 y el total de rivales.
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

  String _glassKey(int row, int col) => '$row-$col';

  /// Gestiona el salto del usuario sobre un cristal de la fila indicada.
  void _onGlassPressed(int row, int col) {
    if (_isGameOver || _hasWon) return;

    // Solo se permite saltar en la fila activa actual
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
      // Cristal frágil: cambia a blanco, resta 1 vida y vuelve a la fila inicial (0)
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
      // Cristal sólido: avanza a la siguiente fila o gana al completar las 8 filas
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

  /// Navega a la pantalla winner.dart al ganar la partida.
  void _navigateToWinner() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.pushNamed(context, '/winner');
    });
  }

  /// Solo los cristales frágiles ya pisados se muestran en blanco;
  /// el resto conservan su color base gris sin alterar la casilla izquierda.
  Color _glassBackgroundColor(int row, int col) {
    if (_brokenGlasses.contains(_glassKey(row, col))) {
      return Colors.white;
    }
    return Colors.grey[500] ?? Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    // Ancho útil tras aplicar 50 px de margen a izquierda y derecha
    final double usableWidth = max(180.0, screenSize.width - 100.0);
    final double glassWidth =
    ((usableWidth - 24) / _columnsPerRow).clamp(70.0, 180.0);

    // Alto adaptable para que las 8 filas encajen en el espacio disponible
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
          // Tablero de 8 filas x 2 cristales con separación lateral de 50 px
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

          // Zona inferior: Avatar + vidas/intentos (o solo "Looser" en rojo si pierde)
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