import 'package:cat_game/data/data_avatar.dart';
import 'package:cat_game/widgets/avatar_logo.dart';
import 'package:flutter/material.dart';

/// Pantalla para elegir los avatares según la cantidad de jugadores.
class SelectAvatar extends StatefulWidget {
  final double _players;

  const SelectAvatar({super.key, required double players}) : _players = players;

  @override
  State<SelectAvatar> createState() {
    return _SelectAvatarState();
  }
}

class _SelectAvatarState extends State<SelectAvatar> {
  late double _players;

  // Única fuente de verdad: guarda los IDs de los avatares seleccionados
  // para evitar duplicados y saber exactamente cuáles están activos.
  final Set<int> _selectedIds = {};

  // Calcula dinámicamente cuántos personajes se han seleccionado.
  double get _contador => _selectedIds.length.toDouble();

  @override
  void initState() {
    super.initState();
    _players = widget._players;
  }

  /// Muestra un aviso en pantalla cuando ya se alcanzó el cupo máximo.
  void _mostrarAlertaCupoLleno() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Cupo completo (${_players.toInt()} jugadores). Quita uno con doble toque para cambiar.',
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  /// Alterna la selección de un avatar respetando el límite de jugadores.
  void _toggleAvatar(int id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        // Si ya estaba seleccionado, se quita de la selección.
        _selectedIds.remove(id);
      } else if (_selectedIds.length < _players) {
        // Solo se agrega si aún no se alcanzó el máximo de jugadores.
        _selectedIds.add(id);
      }else {
        // Si ya está completo el cupo, se muestra la alerta en pantalla.
        _mostrarAlertaCupoLleno();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List avatars = DataAvatar.rawData;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Choose your avatar"),
        actions: [
          // El botón aparece únicamente cuando se completa el cupo de jugadores.
          if (_contador == _players)
            IconButton(
              onPressed: () {
                // Aquí irá la acción para avanzar a la partida con _selectedIds.
              },
              icon: const Icon(Icons.sports_mma, size: 34),
            ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: avatars.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 128,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final avatar = avatars[index];
          final int id = avatar['id'] as int;

          // Se evalúa en cada build a partir de _selectedIds,
          // garantizando que el color y el estado no se pierdan al hacer scroll.
          final bool isSelected = _selectedIds.contains(id);

          return AvatarLogo(
            id: id,
            seleccionado: isSelected,
            onSelect: () {
              if (!isSelected) _toggleAvatar(id);
            },
            onDeselect: () {
              if (isSelected) _toggleAvatar(id);
            },
          );
        },
      ),
    );
  }
}