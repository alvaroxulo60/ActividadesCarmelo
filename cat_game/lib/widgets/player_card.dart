import 'package:cat_game/data/avatar.dart';
import 'package:flutter/cupertino.dart';

class PlayerCard extends StatelessWidget{

  final Avatar _avatar;

  const PlayerCard({super.key, required this._avatar});

  @override
  Widget build(BuildContext context) {
    return GestureDetector();
  }
}