import 'dart:async';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../core/rooster_tips.dart';
import '../../core/theme.dart';

class RoosterLoadingWidget extends StatefulWidget {
  const RoosterLoadingWidget({super.key});

  @override
  State<RoosterLoadingWidget> createState() => _RoosterLoadingWidgetState();
}

class _RoosterLoadingWidgetState extends State<RoosterLoadingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _breatheController;
  late Timer _tipTimer;
  String _currentTip = '';

  @override
  void initState() {
    super.initState();
    _breatheController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
    _tipTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (mounted) {
        setState(() {
          _currentTip = RoosterTips.getRoosterTip(context.locale.languageCode);
        });
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_currentTip.isEmpty) {
      _currentTip = RoosterTips.getRoosterTip(context.locale.languageCode);
    }
  }

  @override
  void dispose() {
    _breatheController.dispose();
    _tipTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _breatheController,
            builder: (context, child) => Transform.scale(
              scale: 1.0 + _breatheController.value * 0.06,
              child: child,
            ),
            child: Image.asset(
              'assets/images/rooster.png',
              width: 120,
              height: 120,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 32),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'rooster_thinking'.tr(),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 6),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    _currentTip,
                    key: ValueKey(_currentTip),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: AppTheme.neonGreen.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
