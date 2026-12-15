import 'package:cat_game/data/avatar.dart';
import 'package:cat_game/widgets/avatar_logo.dart';
import 'package:flutter/material.dart';

/// Tarjeta cuadrada (300x300) que muestra la información de un oponente.
/// Responde a un toque para seleccionar y a un doble toque para deseleccionar.
class PlayerCard extends StatelessWidget {
  final Avatar _avatar;
  final VoidCallback? _onSelect;
  final VoidCallback? _onDeselect;
  final bool _seleccionado;

  const PlayerCard({
    super.key,
    required Avatar avatar,
    VoidCallback? onSelect,
    VoidCallback? onDeselect,
    bool seleccionado = false,
  })  : _avatar = avatar,
        _onSelect = onSelect,
        _onDeselect = onDeselect,
        _seleccionado = seleccionado;

  // Color cuando el oponente está seleccionado
  static const Color _selectedColor = Color.fromRGBO(176, 32, 77, 1);

  // Color por defecto cuando el oponente no está seleccionado
  static const Color _unselectedColor = Color.fromRGBO(14, 83, 98, 1);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!_seleccionado) {
          _onSelect?.call();
        }
      },
      onDoubleTap: () {
        if (_seleccionado) {
          _onDeselect?.call();
        }
      },
      child: SizedBox(
        width: 300,
        height: 300,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              // Fondo de la tarjeta según estado de selección
              Positioned.fill(
                child: ColoredBox(
                  color: _seleccionado ? _selectedColor : _unselectedColor,
                ),
              ),

              // Nombre y apellido centrados en la parte superior
              Positioned(
                top: 14,
                left: 8,
                right: 8,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "I'm ${_avatar.firstName ?? ''}",
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey[300],
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        height: 1.05,
                      ),
                    ),
                    Text(
                      _avatar.lastName ?? '',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.teal[500],
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        height: 1.05,
                      ),
                    ),
                  ],
                ),
              ),

              // Imagen de avatar de 160x160 ubicada abajo a la izquierda
              Positioned(
                left: 0,
                bottom: 0,
                child: SizedBox(
                  width: 160,
                  height: 160,
                  child: Image.asset("assets/avatars/avatar_${_avatar.id}.png"),
                ),
              ),

              // Puesto y edad alineados abajo a la derecha
              Positioned(
                right: 5,
                bottom: 10,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _avatar.jobTitle ?? '',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.grey[300],
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "${_avatar.age ?? ''}",
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.grey[300],
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}