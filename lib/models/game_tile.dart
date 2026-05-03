import 'package:flutter/material.dart';

class GameTile {
  final int id;
  late int x;
  late int y;
  late TileType type;
  bool isMatched = false;
  int matchCount = 0;
  bool isAnimating = false;

  GameTile({
    required this.id,
    required int x,
    required int y,
    required TileType type,
  }) {
    this.x = x;
    this.y = y;
    this.type = type;
  }

  @override
  String toString() => 'GameTile(id: $id, x: $x, y: $y, type: $type)';
}

enum TileType {
  red,
  blue,
  green,
  yellow,
  purple,
  orange,
  bomb,
  wrapped,
  striped,
}

TileType getRandomTileType() {
  final types = [
    TileType.red,
    TileType.blue,
    TileType.green,
    TileType.yellow,
    TileType.purple,
    TileType.orange,
  ];
  types.shuffle();
  return types.first;
}

String getTileEmoji(TileType type) {
  switch (type) {
    case TileType.red:
      return '🍎';
    case TileType.blue:
      return '🫐';
    case TileType.green:
      return '🍏';
    case TileType.yellow:
      return '🍌';
    case TileType.purple:
      return '🍇';
    case TileType.orange:
      return '🍊';
    case TileType.bomb:
      return '💣';
    case TileType.wrapped:
      return '🎁';
    case TileType.striped:
      return '✨';
  }
}

Color getTileColor(TileType type) {
  switch (type) {
    case TileType.red:
      return const Color(0xFFFF6B6B);
    case TileType.blue:
      return const Color(0xFF4D96FF);
    case TileType.green:
      return const Color(0xFF51CF66);
    case TileType.yellow:
      return const Color(0xFFFFD93D);
    case TileType.purple:
      return const Color(0xFFB197FC);
    case TileType.orange:
      return const Color(0xFFFF922B);
    case TileType.bomb:
      return const Color(0xFF2D3436);
    case TileType.wrapped:
      return const Color(0xFFFF1493);
    case TileType.striped:
      return const Color(0xFF00D4FF);
  }
}
