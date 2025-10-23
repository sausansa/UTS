// lib/services/quiz_service.dart
import 'package:flutter/services.dart';
import '../models/quiz_model.dart';

class QuizService {
  // muat file JSON dari assets/quizzes.json
  static Future<List<CategoryModel>> loadCategories() async {
    final raw = await rootBundle.loadString('assets/quizzes.json');
    return parseCategories(raw);
  }

  // mencari kategori berdasarkan nama (case insensitive)
  static Future<List<CategoryModel>> searchCategories(String query) async {
    final cats = await loadCategories();
    if (query.trim().isEmpty) return cats;
    final q = query.toLowerCase();
    return cats.where((c) => c.name.toLowerCase().contains(q)).toList();
  }

  // mengambil quiz pertama di kategori (sederhana)
  static QuizModel? getFirstQuizOfCategory(CategoryModel cat) {
    if (cat.quizzes.isEmpty) return null;
    return cat.quizzes.first;
  }
}
