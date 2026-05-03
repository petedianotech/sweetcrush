import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import '../models/game_tile.dart';
import '../models/game_level.dart';
import 'sound_service.dart';

class GameProvider extends ChangeNotifier {
  late List<List<GameTile>> _grid;
  late GameLevel _currentLevel;
  int _score = 0;
  int _movesRemaining = 0;
  bool _gameOver = false;
  bool _gameWon = false;
  bool _isAnimating = false;
  GameTile? _selectedTile;
  List<GameTile>? _matchedTiles;
  Timer? _gravityTimer;
  final SoundService _soundService = SoundService();
  final List<GameLevel> _levels = getLevelProgression();

  int get score => _score;
  int get movesRemaining => _movesRemaining;
  bool get gameOver => _gameOver;
  bool get gameWon => _gameWon;
  bool get isAnimating => _isAnimating;
  GameLevel get currentLevel => _currentLevel;
  List<List<GameTile>> get grid => _grid;
  GameTile? get selectedTile => _selectedTile;
  List<GameLevel> get levels => _levels;

  GameProvider() {
    _currentLevel = _levels[0];
    _initializeGrid();
  }

  void _initializeGrid() {
    _grid = List.generate(
      _currentLevel.gridSize,
      (y) => List.generate(
        _currentLevel.gridSize,
        (x) => GameTile(
          id: y * _currentLevel.gridSize + x,
          x: x,
          y: y,
          type: getRandomTileType(),
        ),
      ),
    );
    _score = 0;
    _movesRemaining = _currentLevel.movesLimit;
    _gameOver = false;
    _gameWon = false;
    _selectedTile = null;
    _matchedTiles = null;
    _clearThreesAndFalls();
  }

  void selectTile(GameTile tile) {
    if (_isAnimating || _gameOver || _gameWon) return;

    if (_selectedTile == null) {
      _selectedTile = tile;
      _soundService.playSound('button_click');
      notifyListeners();
    } else if (_selectedTile == tile) {
      _selectedTile = null;
      notifyListeners();
    } else if (_isAdjacent(_selectedTile!, tile)) {
      _swapTiles(_selectedTile!, tile);
      _selectedTile = null;
    }
  }

  bool _isAdjacent(GameTile tile1, GameTile tile2) {
    final dx = (tile1.x - tile2.x).abs();
    final dy = (tile1.y - tile2.y).abs();
    return (dx == 1 && dy == 0) || (dx == 0 && dy == 1);
  }

  void _swapTiles(GameTile tile1, GameTile tile2) async {
    _isAnimating = true;
    notifyListeners();

    // Swap
    final tempX = tile1.x;
    final tempY = tile1.y;
    tile1.x = tile2.x;
    tile1.y = tile2.y;
    tile2.x = tempX;
    tile2.y = tempY;

    // Update grid
    _grid[tile1.y][tile1.x] = tile1;
    _grid[tile2.y][tile2.x] = tile2;

    _soundService.playSound('button_click');
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 200));

    final matches = _findMatches();
    if (matches.isNotEmpty) {
      await _processMatches(matches);
    } else {
      // Swap back if no matches
      final tempX = tile1.x;
      final tempY = tile1.y;
      tile1.x = tile2.x;
      tile1.y = tile2.y;
      tile2.x = tempX;
      tile2.y = tempY;

      _grid[tile1.y][tile1.x] = tile1;
      _grid[tile2.y][tile2.x] = tile2;

      _movesRemaining--;
      notifyListeners();

      if (_movesRemaining <= 0) {
        _gameOver = true;
        _soundService.playSound('level_fail');
      }
    }

    _isAnimating = false;
    notifyListeners();
  }

  List<Set<GameTile>> _findMatches() {
    final Set<GameTile> matchedTiles = {};

    // Check horizontal
    for (int y = 0; y < _currentLevel.gridSize; y++) {
      for (int x = 0; x < _currentLevel.gridSize - 2; x++) {
        if (_grid[y][x].type == _grid[y][x + 1].type &&
            _grid[y][x].type == _grid[y][x + 2].type &&
            _grid[y][x].type != TileType.bomb) {
          matchedTiles.add(_grid[y][x]);
          matchedTiles.add(_grid[y][x + 1]);
          matchedTiles.add(_grid[y][x + 2]);
        }
      }
    }

    // Check vertical
    for (int x = 0; x < _currentLevel.gridSize; x++) {
      for (int y = 0; y < _currentLevel.gridSize - 2; y++) {
        if (_grid[y][x].type == _grid[y + 1][x].type &&
            _grid[y][x].type == _grid[y + 2][x].type &&
            _grid[y][x].type != TileType.bomb) {
          matchedTiles.add(_grid[y][x]);
          matchedTiles.add(_grid[y + 1][x]);
          matchedTiles.add(_grid[y + 2][x]);
        }
      }
    }

    // Return as sets of continuous matches
    List<Set<GameTile>> matchGroups = [];
    Set<GameTile> visited = {};

    for (var tile in matchedTiles) {
      if (!visited.contains(tile)) {
        var group = _getMatchGroup(tile, matchedTiles);
        matchGroups.add(group);
        visited.addAll(group);
      }
    }

    return matchGroups;
  }

  Set<GameTile> _getMatchGroup(GameTile start, Set<GameTile> allMatches) {
    final group = <GameTile>{start};
    final queue = <GameTile>[start];

    while (queue.isNotEmpty) {
      final current = queue.removeAt(0);
      final neighbors = [
        if (current.x > 0) _grid[current.y][current.x - 1],
        if (current.x < _currentLevel.gridSize - 1)
          _grid[current.y][current.x + 1],
        if (current.y > 0) _grid[current.y - 1][current.x],
        if (current.y < _currentLevel.gridSize - 1)
          _grid[current.y + 1][current.x],
      ];

      for (var neighbor in neighbors) {
        if (allMatches.contains(neighbor) && !group.contains(neighbor)) {
          group.add(neighbor);
          queue.add(neighbor);
        }
      }
    }

    return group;
  }

  Future<void> _processMatches(List<Set<GameTile>> matchGroups) async {
    for (var matchGroup in matchGroups) {
      final points = _calculatePoints(matchGroup);
      _score += points;

      // Mark as matched
      for (var tile in matchGroup) {
        tile.isMatched = true;
      }

      _soundService.playSound('match');
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 300));

      // Remove matched tiles
      for (var tile in matchGroup) {
        _grid[tile.y][tile.x] = GameTile(
          id: -1,
          x: tile.x,
          y: tile.y,
          type: getRandomTileType(),
        );
      }
    }

    _movesRemaining--;
    notifyListeners();

    // Apply gravity and fill
    await _applyGravityAndFill();

    // Check for more matches
    final newMatches = _findMatches();
    if (newMatches.isNotEmpty) {
      _soundService.playSound('combo');
      await _processMatches(newMatches);
    } else {
      // Check win condition
      if (_score >= _currentLevel.targetScore) {
        _gameWon = true;
        _soundService.playSound('level_complete');
        _updateLevelCompletion();
      } else if (_movesRemaining <= 0) {
        _gameOver = true;
        _soundService.playSound('level_fail');
      }
    }

    notifyListeners();
  }

  int _calculatePoints(Set<GameTile> matchGroup) {
    final basePoints = matchGroup.length * 100;
    final multiplier = (matchGroup.length - 3) * 50;
    return basePoints + multiplier;
  }

  Future<void> _applyGravityAndFill() async {
    // Apply gravity
    for (int x = 0; x < _currentLevel.gridSize; x++) {
      for (int y = _currentLevel.gridSize - 1; y > 0; y--) {
        if (_grid[y][x].id == -1) {
          for (int z = y - 1; z >= 0; z--) {
            if (_grid[z][x].id != -1) {
              _grid[y][x] = _grid[z][x];
              _grid[y][x].y = y;
              _grid[z][x] = GameTile(
                id: -1,
                x: x,
                y: z,
                type: getRandomTileType(),
              );
              break;
            }
          }
        }
      }
    }

    // Fill empty at top
    for (int x = 0; x < _currentLevel.gridSize; x++) {
      for (int y = 0; y < _currentLevel.gridSize; y++) {
        if (_grid[y][x].id == -1) {
          _grid[y][x] = GameTile(
            id: Random().nextInt(10000),
            x: x,
            y: y,
            type: getRandomTileType(),
          );
        }
      }
    }

    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 300));
  }

  void _clearThreesAndFalls() {
    final matches = _findMatches();
    if (matches.isNotEmpty) {
      for (var matchGroup in matches) {
        for (var tile in matchGroup) {
          _grid[tile.y][tile.x] = GameTile(
            id: Random().nextInt(10000),
            x: tile.x,
            y: tile.y,
            type: getRandomTileType(),
          );
        }
      }
      _clearThreesAndFalls();
    }
  }

  void _updateLevelCompletion() {
    if (_currentLevel.bestScore < _score) {
      _currentLevel.bestScore = _score;
      if (_score >= (_currentLevel.targetScore * 1.5).toInt()) {
        _currentLevel.starsEarned = 3;
      } else if (_score >= _currentLevel.targetScore) {
        _currentLevel.starsEarned = 2;
      } else {
        _currentLevel.starsEarned = 1;
      }
    }

    _currentLevel.isCompleted = true;

    // Unlock next level
    if (_currentLevel.levelNumber < _levels.length) {
      _levels[_currentLevel.levelNumber].isUnlocked = true;
    }
  }

  void loadLevel(int levelNumber) {
    _currentLevel = _levels[levelNumber - 1];
    _initializeGrid();
    notifyListeners();
  }

  void resetLevel() {
    _initializeGrid();
    notifyListeners();
  }
}
