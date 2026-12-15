import 'package:cat_game/data/avatar.dart';

class Data {
  final double _players;
  final int? _id;
  final List<Avatar> _opponents;

  const Data({
    required double players,
    required int? id,
    List<Avatar> opponents = const [],
  })  : _players = players,
        _id = id,
        _opponents = opponents;

  int? get id => _id;
  double get players => _players;
  List<Avatar> get opponents => _opponents;
}
  

