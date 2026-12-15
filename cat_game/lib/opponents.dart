import 'package:cat_game/data/avatar.dart';
import 'package:cat_game/data/data.dart';
import 'package:cat_game/data/data_avatar.dart';
import 'package:cat_game/widgets/player_card.dart';
import 'package:flutter/material.dart';

/// Pantalla para seleccionar el número de rivales establecido en términos y condiciones.
class Opponents extends StatefulWidget {
  final Data _data;

  const Opponents({super.key, required Data data}) : _data = data;

  @override
  State<Opponents> createState() => _OpponentsState();
}

class _OpponentsState extends State<Opponents> {
  late final Data _data;
  late final List<Avatar> _opponents;

  // Guardamos los IDs seleccionados aquí para conservar el estado al hacer scroll
  final Set<int> _selectedIds = <int>{};

  int get _maxOpponents => _data.players.round();
  int get _contador => _selectedIds.length;
  bool get _selectionComplete => _contador == _maxOpponents && _maxOpponents > 0;

  @override
  void initState() {
    super.initState();
    _data = widget._data;

    // Excluimos el personaje elegido en la pantalla anterior y leemos las claves reales de rawData
    _opponents = DataAvatar.rawData
        .where((p) => p['id'] != _data.id)
        .map(
          (avatar) => Avatar(
        id: avatar['id'] as int,
        firstName: avatar['first_name'] as String,
        lastName: avatar['last_name'] as String,
        age: avatar['age'] as int,
        jobTitle: avatar['job_title'] as String,
      ),
    )
        .toList();
  }

  void _handleSelect(Avatar avatar) {
    if (_selectedIds.contains(avatar.id)) return;

    if (_contador >= _maxOpponents) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              "Solo puedes seleccionar $_maxOpponents oponentes. Haz doble toque en uno para quitarlo.",
            ),
          ),
        );
      return;
    }

    setState(() {
      _selectedIds.add(avatar.id!);
    });
  }

  void _handleDeselect(Avatar avatar) {
    if (!_selectedIds.contains(avatar.id)) return;

    setState(() {
      _selectedIds.remove(avatar.id);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Choose yours opponents"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                "$_contador/$_maxOpponents",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 300,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _opponents.length,
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final avatar = _opponents[index];
                  final isSelected =
                      avatar.id != null && _selectedIds.contains(avatar.id);

                  return PlayerCard(
                    key: ValueKey(avatar.id),
                    avatar: avatar,
                    seleccionado: isSelected,
                    onSelect: () => _handleSelect(avatar),
                    onDeselect: () => _handleDeselect(avatar),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            if (_selectionComplete)
              TextButton(
                onPressed: () {
                  final selectedOpponents = _opponents
                      .where((a) => a.id != null && _selectedIds.contains(a.id))
                      .toList();

                  Navigator.pushNamed(
                    context,
                    "/game",
                    arguments: Data(
                      players: _data.players,
                      id: _data.id,
                      opponents: selectedOpponents,
                    ),
                  );
                },
                child: const Text("Here we go!!!"),
              ),
          ],
        ),
      ),
    );
  }
}