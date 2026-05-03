import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/game_provider.dart';
import '../services/sound_service.dart';
import 'game_screen.dart';
import 'levels_screen.dart';
import 'settings_screen.dart';
import '../widgets/gradient_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _floatController;
  final SoundService _soundService = SoundService();

  @override
  void initState() {
    super.initState();
    _soundService.playMusic('background');

    _scaleController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _floatController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFFFF6B9D).withOpacity(0.8),
              const Color(0xFFC44569).withOpacity(0.8),
              const Color(0xFF8E2DE2).withOpacity(0.8),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Title with animation
                    AnimatedBuilder(
                      animation: _scaleController,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: 1.0 + (_scaleController.value * 0.1),
                          child: child,
                        );
                      },
                      child: Text(
                        'SweetCrush',
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 56,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.3),
                                  offset: const Offset(2, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Subtitle
                    Text(
                      '🍭 Sweet Bursts 🍬',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.white70,
                            fontSize: 20,
                          ),
                    ),
                    const SizedBox(height: 60),

                    // Floating candy icons
                    SizedBox(
                      height: 120,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildFloatingCandy('🍎', _floatController),
                          _buildFloatingCandy('🍇', _floatController),
                          _buildFloatingCandy('🍊', _floatController),
                        ],
                      ),
                    ),

                    const SizedBox(height: 60),

                    // Play Button
                    GradientButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const GameScreen(),
                          ),
                        );
                      },
                      label: 'PLAY',
                      width: 250,
                      height: 60,
                      fontSize: 24,
                    ),

                    const SizedBox(height: 16),

                    // Levels Button
                    GradientButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LevelsScreen(),
                          ),
                        );
                      },
                      label: 'LEVELS',
                      width: 250,
                      height: 60,
                      fontSize: 24,
                      colors: [
                        const Color(0xFF4D96FF),
                        const Color(0xFF0073E6),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Settings Button
                    GradientButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SettingsScreen(),
                          ),
                        );
                      },
                      label: 'SETTINGS',
                      width: 250,
                      height: 60,
                      fontSize: 24,
                      colors: [
                        const Color(0xFF51CF66),
                        const Color(0xFF2D5016),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingCandy(String emoji, AnimationController controller) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, sin(controller.value * 3.14159 * 2) * 20),
          child: child,
        );
      },
      child: Text(
        emoji,
        style: const TextStyle(fontSize: 48),
      ),
    );
  }
}
