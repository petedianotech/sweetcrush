import 'package:flutter/material.dart';
import '../models/game_tile.dart';

class GameTileWidget extends StatefulWidget {
  final GameTile tile;
  final VoidCallback onTap;
  final bool isSelected;
  final double size;

  const GameTileWidget({
    Key? key,
    required this.tile,
    required this.onTap,
    required this.isSelected,
    required this.size,
  }) : super(key: key);

  @override
  State<GameTileWidget> createState() => _GameTileWidgetState();
}

class _GameTileWidgetState extends State<GameTileWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _rotateAnimation = Tween<double>(begin: 0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(GameTileWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tile.type != widget.tile.type) {
      _controller.forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                getTileColor(widget.tile.type),
                getTileColor(widget.tile.type).withOpacity(0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
            border: widget.isSelected
                ? Border.all(
                    color: Colors.white,
                    width: 3,
                  )
                : null,
            boxShadow: [
              BoxShadow(
                color: getTileColor(widget.tile.type).withOpacity(0.4),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
              if (widget.isSelected)
                BoxShadow(
                  color: Colors.white.withOpacity(0.6),
                  blurRadius: 16,
                  offset: const Offset(0, 0),
                ),
            ],
          ),
          child: Center(
            child: Text(
              getTileEmoji(widget.tile.type),
              style: const TextStyle(
                fontSize: 32,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
