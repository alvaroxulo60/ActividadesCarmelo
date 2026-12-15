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
  double _players = 0;

  bool get _hasSelectedAvatar => _selectedAvatarId != null;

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
    _players = widget._players;
  }


  @override
  Widget build(BuildContext context) {
    final List avatars = DataAvatar.rawData;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Choose your avatar"),
        actions: [
          if (_hasSelectedAvatar)
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, "/opponents", arguments: Data(players: _players, id: _selectedAvatarId));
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
          final bool isSelected = _selectedAvatarId == id;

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