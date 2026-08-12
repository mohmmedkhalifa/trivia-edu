import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:confetti/confetti.dart';
import '../core/progress_service.dart';
import '../core/rooster_tips.dart';
import '../core/sound_service.dart';
import '../core/theme.dart';
import '../models/quiz_session.dart';

class SummaryScreen extends StatefulWidget {
  final int score;
  final int previousBadgeCount;
  final String category;

  const SummaryScreen({
    super.key,
    required this.score,
    required this.previousBadgeCount,
    required this.category,
  });

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  late ConfettiController _confettiController;
  late List<bool> _starVisible;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );

    final starCount = _starCount(widget.score);
    _starVisible = List.filled(starCount, false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final xpGained = widget.score * 10;
      context.read<ProgressService>().addSession(
        QuizSession(
          date: DateTime.now(),
          category: widget.category,
          score: widget.score,
          totalQuestions: 10,
          xpEarned: xpGained,
        ),
      );
      if (widget.score >= 6) {
        _confettiController.play();
      }
      _animateStars();
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  int _starCount(int score) {
    if (score <= 3) return 1;
    if (score <= 6) return 2;
    return 3;
  }

  Future<void> _animateStars() async {
    for (int i = 0; i < _starVisible.length; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      if (!mounted) return;
      setState(() => _starVisible[i] = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final xpGained = widget.score * 10;
    final lang = context.locale.languageCode;

    return Consumer<ProgressService>(
      builder: (context, progress, _) {
        final newBadges = progress.badges.length - widget.previousBadgeCount;

        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(title: Text('app_title'.tr())),
          body: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(gradient: AppTheme.gradientBg),
                child: SafeArea(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    children: [
                      if (newBadges > 0) _BadgeUnlockBanner(count: newBadges),
                      const SizedBox(height: 12),
                      _ScoreCard(
                        score: widget.score,
                        xpGained: xpGained,
                        progress: progress,
                        starCount: _starVisible,
                      ),
                      const SizedBox(height: 20),
                      _RoosterCard(lang: lang),
                      const SizedBox(height: 28),
                      _HomeButton(),
                    ],
                  ),
                ),
              ),
              if (widget.score >= 6)
                ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirectionality: BlastDirectionality.explosive,
                  shouldLoop: false,
                  numberOfParticles: 20,
                  maxBlastForce: 20,
                  minBlastForce: 5,
                  gravity: 0.3,
                  colors: const [
                    Color(0xFF7C4DFF),
                    Color(0xFFFFB300),
                    Color(0xFF39FF14),
                    Color(0xFFFF1744),
                    Colors.cyan,
                    Colors.pink,
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}

class _BadgeUnlockBanner extends StatelessWidget {
  final int count;
  const _BadgeUnlockBanner({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFB300), Color(0xFF7C4DFF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFB300).withValues(alpha: 0.4),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.emoji_events, color: Colors.white, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              count == 1
                  ? 'new_badge'.tr()
                  : 'new_badges_plural'.tr(namedArgs: {'count': '$count'}),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  final int score;
  final int xpGained;
  final ProgressService progress;
  final List<bool> starCount;
  const _ScoreCard({
    required this.score,
    required this.xpGained,
    required this.progress,
    required this.starCount,
  });

  @override
  Widget build(BuildContext context) {
    final total = 10;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(starCount.length, (i) {
              return AnimatedScale(
                scale: starCount[i] ? 1.0 : 0.0,
                duration: Duration(milliseconds: 400 + i * 100),
                curve: Curves.elasticOut,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    Icons.star_rounded,
                    size: 40,
                    color: const Color(0xFFFFB300),
                    shadows: const [
                      Shadow(color: Color(0x80FFB300), blurRadius: 12),
                    ],
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Text(
            '${'score'.tr()}: $score / $total',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: const Color(0xFF7C4DFF),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'xp_gained'.tr(namedArgs: {'xp': '$xpGained'}),
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(color: const Color(0xFFFFB300)),
          ),
          const SizedBox(height: 16),
          Divider(color: Colors.white.withValues(alpha: 0.1)),
          const SizedBox(height: 12),
          _StatRow(
            icon: Icons.stars_rounded,
            label: 'total_xp'.tr(),
            value: '${progress.totalXp}',
          ),
          const SizedBox(height: 8),
          _StatRow(
            icon: Icons.trending_up_rounded,
            label: 'level'.tr(),
            value: '${progress.level}',
          ),
          const SizedBox(height: 8),
          _StatRow(
            icon: Icons.local_fire_department,
            label: 'current_streak'.tr(),
            value: progress.dailyStreak == 1
                ? 'streak_days'.tr(
                    namedArgs: {'count': '${progress.dailyStreak}'},
                  )
                : 'streak_days_plural'.tr(
                    namedArgs: {'count': '${progress.dailyStreak}'},
                  ),
          ),
          if (progress.badges.isNotEmpty) ...[
            const SizedBox(height: 12),
            Divider(color: Colors.white.withValues(alpha: 0.1)),
            const SizedBox(height: 12),
            Text('badges'.tr(), style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: progress.badges
                  .map(
                    (b) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: AppTheme.rewardBadge(),
                      child: Text(
                        b,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF7C4DFF)),
        const SizedBox(width: 8),
        Text(label, style: Theme.of(context).textTheme.bodyLarge),
        const Spacer(),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

class _RoosterCard extends StatelessWidget {
  final String lang;
  const _RoosterCard({required this.lang});

  @override
  Widget build(BuildContext context) {
    final tip = RoosterTips.getRoosterTip(lang);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.elasticOut,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
          borderRadius: BorderRadius.circular(20),
          gradient: AppTheme.gradientCard,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('🐔', style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(width: 8),
                Text(
                  'rooster_says'.tr(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: const Color(0xFF7C4DFF),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              tip,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: () {
          SoundService.playPop();
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
        icon: const Icon(Icons.home_rounded),
        label: Text('home'.tr()),
      ),
    );
  }
}
