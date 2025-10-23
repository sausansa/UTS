// lib/models/quiz_model.dart
import 'dart:convert';

class OptionModel {
  final String id;
  final String text;
  OptionModel({required this.id, required this.text});
  factory OptionModel.fromMap(Map<String, dynamic> m) =>
      OptionModel(id: m['id'], text: m['text']);
}

class QuestionModel {
  final String id;
  final String text;
  final List<OptionModel> options;
  final String answer;
  final String explanation;

  QuestionModel({
    required this.id,
    required this.text,
    required this.options,
    required this.answer,
    required this.explanation,
  });

  factory QuestionModel.fromMap(Map<String, dynamic> m) => QuestionModel(
        id: m['id'],
        text: m['text'],
        options: (m['options'] as List)
            .map((e) => OptionModel.fromMap(e))
            .toList(),
        answer: m['answer'],
        explanation: m['explanation'] ?? '',
      );
}

class QuizModel {
  final String id;
  final String title;
  final List<QuestionModel> questions;

  QuizModel({required this.id, required this.title, required this.questions});

  factory QuizModel.fromMap(Map<String, dynamic> m) => QuizModel(
        id: m['id'],
        title: m['title'],
        questions: (m['questions'] as List)
            .map((e) => QuestionModel.fromMap(e))
            .toList(),
      );
}

class CategoryModel {
  final String id;
  final String name;
  final String description;
  final List<QuizModel> quizzes;

  CategoryModel({
    required this.id,
    required this.name,
    required this.description,
    required this.quizzes,
  });

  factory CategoryModel.fromMap(Map<String, dynamic> m) => CategoryModel(
        id: m['id'],
        name: m['name'],
        description: m['description'] ?? '',
        quizzes: (m['quizzes'] as List)
            .map((e) => QuizModel.fromMap(e))
            .toList(),
      );
}

// helper parse full json string
List<CategoryModel> parseCategories(String jsonStr) {
  final map = json.decode(jsonStr) as Map<String, dynamic>;
  final cats = (map['categories'] as List)
      .map((e) => CategoryModel.fromMap(e))
      .toList();
  return cats;
}
