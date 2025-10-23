// lib/services/history_service.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class QuizHistory {
  final String categoryId;
  final String categoryName;
  final int score;
  final int total;
  final DateTime timestamp;

  QuizHistory({
    required this.categoryId,
    required this.categoryName,
    required this.score,
    required this.total,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() => {
        'categoryId': categoryId,
        'categoryName': categoryName,
        'score': score,
        'total': total,
        'timestamp': timestamp.toIso8601String(),
      };

  factory QuizHistory.fromMap(Map<String, dynamic> m) => QuizHistory(
        categoryId: m['categoryId'],
        categoryName: m['categoryName'],
        score: m['score'],
        total: m['total'],
        timestamp: DateTime.parse(m['timestamp']),
      );
}

class HistoryService {
  static const _kKey = 'quiz_history_v1';

  static Future<void> saveHistory(QuizHistory h) async {
    final sp = await SharedPreferences.getInstance();
    final list = sp.getStringList(_kKey) ?? [];
    list.insert(0, json.encode(h.toMap())); // paling baru di depan
    await sp.setStringList(_kKey, list);
  }

  static Future<List<QuizHistory>> loadHistory() async {
    final sp = await SharedPreferences.getInstance();
    final list = sp.getStringList(_kKey) ?? [];
    return list.map((s) => QuizHistory.fromMap(json.decode(s))).toList();
  }

  static Future<void> clearHistory() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_kKey);
  }
}
