import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/game_provider.dart';
import '../widgets/game_tile_widget.dart';
import '../widgets/game_hud.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFFFFE66D).withOpacity(0.9),
              const Color(0xFFFF6B9D).withOpacity(0.9),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // HUD
              const GameHUD(),

              // Game Grid
              Expanded(
                child: Consumer<GameProvider>(
                  builder: (context, gameProvider, _) {
                    if (gameProvider.gameOver || gameProvider.gameWon) {
                      return _buildGameOverScreen(context, gameProvider);
                    }

                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: _buildGameGrid(context, gameProvider),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameGrid(BuildContext context, GameProvider gameProvider) {
    final gridSize = gameProvider.currentLevel.gridSize;
    final grid = gameProvider.grid;

    final screenWidth = MediaQuery.of(context).size.width;
    final tileSize = (screenWidth - 64) / gridSize;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: gridSize,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
          ),
          itemCount: gridSize * gridSize,
          itemBuilder: (context, index) {
            final y = index ~/ gridSize;
            final x = index % gridSize;
            final tile = grid[y][x];

            return GameTileWidget(
              tile: tile,
              onTap: () => gameProvider.selectTile(tile),
              isSelected:
                  gameProvider.selectedTile == tile,
              size: tileSize,
            );
          },
        ),
      ),
    );
  }

  Widget _buildGameOverScreen(
    BuildContext context,
    GameProvider gameProvider,
  ) {
    final isWon = gameProvider.gameWon;

    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.all(32),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isWon ? '🎉 LEVEL COMPLETE! 🎉' : '💔 GAME OVER 💔',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: isWon ? const Color(0xFF51CF66) : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              if (isWon)
                Column(
                  children: [
                    Text(
                      'Final Score: ${gameProvider.score}',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.black87,
                          ),
                    ),
                    const SizedBox(height: 16),
                    _buildStarRating(gameProvider),
                    const SizedBox(height: 24),
                  ],
                )
              else
                Column(
                  children: [
                    Text(
                      'Score: ${gameProvider.score}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Target: ${gameProvider.currentLevel.targetScore}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.home),
                    label: const Text('HOME'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => gameProvider.resetLevel(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('RETRY'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStarRating(GameProvider gameProvider) {
    final stars = gameProvider.currentLevel.starsEarned;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        3,
        (index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            index < stars ? '⭐' : '☆',
            style: const TextStyle(fontSize: 40),
          ),
        ),
      ),
    );
  }
}
