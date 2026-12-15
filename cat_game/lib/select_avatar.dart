import 'package:cat_game/data/data.dart';
import 'package:cat_game/data/data_avatar.dart';
import 'package:cat_game/widgets/avatar_logo.dart';
import 'package:flutter/material.dart';

/// Pantalla para elegir tu avatar y reenviar el número de jugadores a la siguiente pantalla.
class SelectAvatar extends StatefulWidget {
  // Recibimos _players para pasarlo adelante al cambiar de pantalla.
  final double _players;

  const SelectAvatar({super.key, required double players}) : _players = players;

  @override
  State<SelectAvatar> createState() {
    return _SelectAvatarState();
  }
}

class _SelectAvatarState extends State<SelectAvatar> {
  // ID del único avatar elegido por el usuario.
  int? _selectedAvatarId;
  // Copia local del número de jugadores recibida desde el widget.
  double _players = 0;

  // Devuelve true si hay algún avatar seleccionado actualmente.
  bool get _hasSelectedAvatar => _selectedAvatarId != null;

  // Selecciona o deselecciona el avatar según su id y actualiza la vista.
  void _toggleAvatar(int id) {
    setState(() {
      if (_selectedAvatarId == id) {
        _selectedAvatarId = null;
      } else {
        _selectedAvatarId = id;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    // Inicializa _players con el valor pasado a SelectAvatar.
    _players = widget._players;
  }

  @override
  Widget build(BuildContext context) {
    // Obtiene la lista de avatares disponibles desde DataAvatar.
    final List avatars = DataAvatar.rawData;

    return Scaffold(
      // Barra superior con el título de la pantalla y el botón para avanzar.
      appBar: AppBar(
        title: const Text("Choose your avatar"),
        actions: [
          // Muestra el icono de continuar solo cuando se ha elegido un avatar.
          if (_hasSelectedAvatar)
            IconButton(
              onPressed: () {
                // Navega a la pantalla de oponentes pasando los datos elegidos.
                Navigator.pushNamed(context, "/opponents", arguments: Data(players: _players, id: _selectedAvatarId));
              },
              icon: const Icon(Icons.sports_mma, size: 34),
            ),
        ],
      ),
      // Cuadrícula adaptable que muestra todos los avatares disponibles.
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: avatars.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 128,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          // Recupera el mapa del avatar actual y comprueba si está seleccionado.
          final avatar = avatars[index];
          final int id = avatar['id'] as int;
          final bool isSelected = _selectedAvatarId == id;

          // Construye cada elemento de la cuadrícula con su estado y callbacks.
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