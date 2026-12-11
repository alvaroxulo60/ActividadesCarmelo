import 'package:flutter/material.dart';

/// Widget visual de un avatar individual que responde a gestos de selección.
class AvatarLogo extends StatelessWidget {
  final int _id;
  final bool _seleccionado;
  final VoidCallback? onSelect;
  final VoidCallback? onDeselect;

  static const Color selectedColor = Color.fromRGBO(176, 32, 77, 1);
  static const Color unselectedColor = Color.fromRGBO(14, 83, 98, 1);

  // Se usan nombres públicos en el constructor (id, seleccionado)
  // y se asignan a los campos privados (_id, _seleccionado).
  const AvatarLogo({
    super.key,
    required int id,
    bool seleccionado = false,
    this.onSelect,
    this.onDeselect,
  })  : _id = id,
        _seleccionado = seleccionado;

  @override
  Widget build(BuildContext context) {
    final String imagePath = "assets/avatars/avatar_$_id.png";

    return GestureDetector(
      // Mantener pulsado selecciona el avatar.
      onLongPress: onSelect,
      // El doble toque solo se habilita si el avatar ya está seleccionado,
      // evitando deseleccionar accidentalmente uno que no estaba activo.
      onDoubleTap: _seleccionado ? onDeselect : null,
      child: CircleAvatar(
        radius: 54,
        // El fondo cambia según el estado recibido desde SelectAvatar.
        backgroundColor: _seleccionado ? selectedColor : unselectedColor,
        child: Image.asset(
          imagePath,
          width: 64,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}