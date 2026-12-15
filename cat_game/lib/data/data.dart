import 'package:cat_game/data/avatar.dart';

/// Modelo inmutable que transporta el estado global de la partida entre pantallas:
/// - [_players]: número de jugadores/rivales configurados en términos y condiciones.
/// - [_id]: identificador del avatar elegido por el usuario como personaje principal.
/// - [_opponents]: lista opcional de oponentes seleccionados para enfrentarse.
class Data {
  final double _players;
  final int? _id;
  final List<Avatar> _opponents;

  /// Crea una instancia de [Data]. Si no se indican oponentes, usa una lista vacía por defecto.
  const Data({
    required double players,
    required int? id,
    List<Avatar> opponents = const [],
  })  : _players = players,
        _id = id,
        _opponents = opponents;

  /// ID del avatar del jugador principal.
  int? get id => _id;

  /// Cantidad de jugadores/rivales establecida previamente.
  double get players => _players;

  /// Lista de oponentes seleccionados para la partida.
  List<Avatar> get opponents => _opponents;
}