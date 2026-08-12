import 'package:flutter/material.dart';
import '../theme.dart';

class GameButton extends StatefulWidget {
  final String text;
  final bool isCorrect;
  final bool isSelected;
  final bool isAnswered;
  final VoidCallback onTap;

  const GameButton({
    super.key,
    required this.text,
    required this.isCorrect,
    required this.isSelected,
    required this.isAnswered,
    required this.onTap,
  });

  @override
  State<GameButton> createState() => _GameButtonState();
}

class _GameButtonState extends State<GameButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  Color _resolveBg() {
    if (!widget.isAnswered) return const Color(0x33FFFFFF);
    if (widget.isCorrect) return AppTheme.neonGreen.withValues(alpha: 0.2);
    if (widget.isSelected) return AppTheme.brightRed.withValues(alpha: 0.2);
    return const Color(0x11FFFFFF);
  }

  Color _resolveBorder() {
    if (!widget.isAnswered) return const Color(0x44FFFFFF);
    if (widget.isCorrect) return AppTheme.neonGreen;
    if (widget.isSelected) return AppTheme.brightRed;
    return const Color(0x22FFFFFF);
  }

  Color _resolveText() {
    if (!widget.isAnswered) return Colors.white;
    if (widget.isCorrect) return AppTheme.neonGreen;
    if (widget.isSelected) return AppTheme.brightRed;
    return Colors.white38;
  }

  IconData? _resolveIcon() {
    if (!widget.isAnswered) return null;
    if (widget.isCorrect) return Icons.check_circle_rounded;
    if (widget.isSelected) return Icons.cancel_rounded;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(scale: _scaleAnimation.value, child: child);
      },
      child: GestureDetector(
        onTapDown: widget.isAnswered
            ? null
            : (_) {
                setState(() => _isPressed = true);
                _scaleController.forward();
              },
        onTapUp: widget.isAnswered
            ? null
            : (_) {
                setState(() => _isPressed = false);
                _scaleController.reverse();
                widget.onTap();
              },
        onTapCancel: () {
          setState(() => _isPressed = false);
          _scaleController.reverse();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
          decoration: BoxDecoration(
            color: _resolveBg(),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _resolveBorder(),
              width: widget.isAnswered ? 2 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: _resolveBorder().withValues(alpha: 0.3),
                blurRadius: _isPressed ? 4 : 12,
                offset: Offset(0, _isPressed ? 2 : 6),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.text,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: _resolveText(),
                    height: 1.3,
                  ),
                ),
              ),
              if (_resolveIcon() != null)
                Icon(_resolveIcon(), color: _resolveText(), size: 24),
            ],
          ),
        ),
      ),
    );
  }
}
