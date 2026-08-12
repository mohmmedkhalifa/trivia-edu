import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../core/progress_service.dart';
import '../core/theme.dart';
import '../models/category.dart';
import '../models/quiz_session.dart';

class DailyReportScreen extends StatelessWidget {
  const DailyReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProgressService>(
      builder: (context, progress, _) {
        final report = progress.getDailyReport();

        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(title: Text('todays_achievement'.tr())),
          body: Container(
            decoration: const BoxDecoration(gradient: AppTheme.gradientBg),
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                children: [
                  _DateHeader(),
                  const SizedBox(height: 16),
                  _SummaryRow(report: report),
                  const SizedBox(height: 24),
                  if (report.totalQuizzes > 0) ...[
                    _TodayTimeline(sessions: report.sessions),
                    const SizedBox(height: 24),
                  ],
                  _BadgesToday(badges: report.newBadges),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DateHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final formatted = DateFormat('EEEE, MMMM d, yyyy').format(DateTime.now());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'todays_achievement'.tr(),
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          formatted,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.white54, fontSize: 14),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final DailyReport report;
  const _SummaryRow({required this.report});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SummaryCard(
            icon: Icons.quiz_rounded,
            label: 'completed'.tr(),
            value: '${report.totalQuizzes}',
            color: const Color(0xFF7C4DFF),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _SummaryCard(
            icon: Icons.stars_rounded,
            label: 'xp_earned'.tr(),
            value: '+${report.totalXp}',
            color: const Color(0xFFFFB300),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _SummaryCard(
            icon: Icons.track_changes_rounded,
            label: 'accuracy'.tr(),
            value: '${report.accuracy.toStringAsFixed(0)}%',
            color: report.accuracy >= 70
                ? AppTheme.neonGreen
                : report.accuracy >= 40
                ? const Color(0xFFFFB300)
                : AppTheme.brightRed,
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _SummaryCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.white54,
            ),
          ),
        ],
      ),
    );
  }
}

class _TodayTimeline extends StatelessWidget {
  final List<QuizSession> sessions;
  const _TodayTimeline({required this.sessions});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'todays_quizzes'.tr(),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),
        ...List.generate(sessions.length, (i) {
          final session = sessions[sessions.length - 1 - i];
          final cat = TriviaCategory.all.firstWhere(
            (c) => c.name == session.category,
            orElse: () => TriviaCategory.all.first,
          );
          final time = DateFormat('HH:mm').format(session.date);
          final pct = session.totalQuestions > 0
              ? (session.score / session.totalQuestions * 100).round()
              : 0;

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: AppTheme.gradientCard,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: cat.color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(cat.icon, color: cat.color, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cat.key.tr(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          time,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.white38,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          'correct_answers'.tr(
                            namedArgs: {
                              'score': '${session.score}',
                              'total': '${session.totalQuestions}',
                            },
                          ),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: pct >= 70
                          ? AppTheme.neonGreen.withValues(alpha: 0.2)
                          : pct >= 40
                          ? const Color(0xFFFFB300).withValues(alpha: 0.2)
                          : AppTheme.brightRed.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$pct%',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: pct >= 70
                            ? AppTheme.neonGreen
                            : pct >= 40
                            ? const Color(0xFFFFB300)
                            : AppTheme.brightRed,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _BadgesToday extends StatelessWidget {
  final List<String> badges;
  const _BadgesToday({required this.badges});

  @override
  Widget build(BuildContext context) {
    if (badges.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('badges'.tr(), style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: badges.map((b) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: AppTheme.rewardBadge(),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.emoji_events, size: 18, color: Colors.black),
                  const SizedBox(width: 6),
                  Text(
                    b,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
