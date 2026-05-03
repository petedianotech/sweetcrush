class GameLevel {
  final int levelNumber;
  final int gridSize;
  final int targetScore;
  final int movesLimit;
  final LevelDifficulty difficulty;
  final List<LevelObjective> objectives;
  bool isUnlocked;
  bool isCompleted;
  int bestScore;
  int starsEarned;

  GameLevel({
    required this.levelNumber,
    required this.gridSize,
    required this.targetScore,
    required this.movesLimit,
    required this.difficulty,
    required this.objectives,
    this.isUnlocked = false,
    this.isCompleted = false,
    this.bestScore = 0,
    this.starsEarned = 0,
  });

  bool get isStar3 => bestScore >= (targetScore * 1.5).toInt();
  bool get isStar2 => bestScore >= targetScore;
  bool get isStar1 => bestScore > 0;
}

enum LevelDifficulty { easy, medium, hard, expert }

class LevelObjective {
  final String description;
  final int targetCount;
  int currentCount;
  bool isCompleted;

  LevelObjective({
    required this.description,
    required this.targetCount,
    this.currentCount = 0,
    this.isCompleted = false,
  });
}

List<GameLevel> getLevelProgression() {
  return [
    GameLevel(
      levelNumber: 1,
      gridSize: 6,
      targetScore: 1000,
      movesLimit: 25,
      difficulty: LevelDifficulty.easy,
      objectives: [
        LevelObjective(description: 'Reach 1000 points', targetCount: 1000),
      ],
      isUnlocked: true,
    ),
    GameLevel(
      levelNumber: 2,
      gridSize: 6,
      targetScore: 2000,
      movesLimit: 20,
      difficulty: LevelDifficulty.easy,
      objectives: [
        LevelObjective(description: 'Score 2000 points', targetCount: 2000),
      ],
      isUnlocked: true,
    ),
    GameLevel(
      levelNumber: 3,
      gridSize: 7,
      targetScore: 3500,
      movesLimit: 20,
      difficulty: LevelDifficulty.medium,
      objectives: [
        LevelObjective(description: 'Score 3500 points', targetCount: 3500),
      ],
      isUnlocked: false,
    ),
    GameLevel(
      levelNumber: 4,
      gridSize: 7,
      targetScore: 5000,
      movesLimit: 18,
      difficulty: LevelDifficulty.medium,
      objectives: [
        LevelObjective(description: 'Score 5000 points', targetCount: 5000),
      ],
      isUnlocked: false,
    ),
    GameLevel(
      levelNumber: 5,
      gridSize: 8,
      targetScore: 7500,
      movesLimit: 15,
      difficulty: LevelDifficulty.hard,
      objectives: [
        LevelObjective(description: 'Score 7500 points', targetCount: 7500),
      ],
      isUnlocked: false,
    ),
    GameLevel(
      levelNumber: 6,
      gridSize: 8,
      targetScore: 10000,
      movesLimit: 15,
      difficulty: LevelDifficulty.hard,
      objectives: [
        LevelObjective(description: 'Score 10000 points', targetCount: 10000),
      ],
      isUnlocked: false,
    ),
    GameLevel(
      levelNumber: 7,
      gridSize: 8,
      targetScore: 12500,
      movesLimit: 12,
      difficulty: LevelDifficulty.expert,
      objectives: [
        LevelObjective(description: 'Score 12500 points', targetCount: 12500),
      ],
      isUnlocked: false,
    ),
    GameLevel(
      levelNumber: 8,
      gridSize: 9,
      targetScore: 15000,
      movesLimit: 12,
      difficulty: LevelDifficulty.expert,
      objectives: [
        LevelObjective(description: 'Score 15000 points', targetCount: 15000),
      ],
      isUnlocked: false,
    ),
  ];
}
