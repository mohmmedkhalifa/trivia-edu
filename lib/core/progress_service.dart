import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quiz_session.dart';

class DailyReport {
  final int totalQuizzes;
  final int totalXp;
  final List<String> newBadges;
  final List<QuizSession> sessions;
  final double accuracy;

  const DailyReport({
    required this.totalQuizzes,
    required this.totalXp,
    required this.newBadges,
    required this.sessions,
    required this.accuracy,
  });
}

class ProgressService extends ChangeNotifier {
  static const _xpKey = 'total_xp';
  static const _streakKey = 'daily_streak';
  static const _lastPlayedKey = 'last_played_date';
  static const _badgesKey = 'unlocked_badges';
  static const _sessionsKey = 'quiz_sessions';

  int _totalXp = 0;
  int _dailyStreak = 0;
  List<String> _badges = [];
  List<QuizSession> _sessions = [];

  int get totalXp => _totalXp;
  int get level => (_totalXp ~/ 100) + 1;
  int get dailyStreak => _dailyStreak;
  List<String> get badges => List.unmodifiable(_badges);
  List<QuizSession> get sessions => List.unmodifiable(_sessions);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _totalXp = prefs.getInt(_xpKey) ?? 0;
    _dailyStreak = prefs.getInt(_streakKey) ?? 0;
    _badges = prefs.getStringList(_badgesKey) ?? [];
    _sessions = _decodeSessions(prefs.getString(_sessionsKey));
    notifyListeners();
  }

  List<QuizSession> _decodeSessions(String? raw) {
    if (raw == null) return [];
    final list = json.decode(raw) as List<dynamic>;
    return list
        .map((e) => QuizSession.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> addSession(QuizSession session) async {
    _sessions.add(session);
    await _saveSessions();
  }

  Future<void> _saveSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = json.encode(_sessions.map((s) => s.toJson()).toList());
    await prefs.setString(_sessionsKey, raw);
  }

  Future<void> addCorrectAnswer() async {
    final prefs = await SharedPreferences.getInstance();
    _totalXp += 10;

    final today = DateTime.now().difference(DateTime(0)).inDays;
    final lastPlayed = prefs.getInt(_lastPlayedKey);

    if (lastPlayed == null || lastPlayed < today - 1) {
      _dailyStreak = 1;
    } else if (lastPlayed == today - 1) {
      _dailyStreak += 1;
    }

    await prefs.setInt(_lastPlayedKey, today);
    await _checkBadges(prefs);
    await prefs.setInt(_xpKey, _totalXp);
    await prefs.setInt(_streakKey, _dailyStreak);
    notifyListeners();
  }

  Future<void> _checkBadges(SharedPreferences prefs) async {
    final updated = [..._badges];

    if (_totalXp >= 10 && !updated.contains('Trivia Novice')) {
      updated.add('Trivia Novice');
    }
    if (_totalXp >= 500 && !updated.contains('Science Master')) {
      updated.add('Science Master');
    }
    if (_totalXp >= 1000 && !updated.contains('Quiz Pro')) {
      updated.add('Quiz Pro');
    }
    if (_totalXp >= 2000 && !updated.contains('Trivia Legend')) {
      updated.add('Trivia Legend');
    }
    if (_dailyStreak >= 7 && !updated.contains('Weekly Warrior')) {
      updated.add('Weekly Warrior');
    }
    if (_dailyStreak >= 30 && !updated.contains('Monthly Streak')) {
      updated.add('Monthly Streak');
    }

    if (updated.length != _badges.length) {
      _badges = updated;
      await prefs.setStringList(_badgesKey, _badges);
    }
  }

  DailyReport getDailyReport() {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);

    final todaySessions = _sessions
        .where((s) => s.date.isAfter(startOfDay))
        .toList();

    final totalQuestions = todaySessions.fold(
      0,
      (sum, s) => sum + s.totalQuestions,
    );
    final totalCorrect = todaySessions.fold(0, (sum, s) => sum + s.score);
    final accuracy = totalQuestions > 0
        ? (totalCorrect / totalQuestions) * 100
        : 0.0;

    return DailyReport(
      totalQuizzes: todaySessions.length,
      totalXp: todaySessions.fold(0, (sum, s) => sum + s.xpEarned),
      newBadges: _badges,
      sessions: todaySessions,
      accuracy: accuracy,
    );
  }

  Future<void> reset() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_xpKey);
    await prefs.remove(_streakKey);
    await prefs.remove(_lastPlayedKey);
    await prefs.remove(_badgesKey);
    await prefs.remove(_sessionsKey);
    _totalXp = 0;
    _dailyStreak = 0;
    _badges = [];
    _sessions = [];
    notifyListeners();
  }
}
