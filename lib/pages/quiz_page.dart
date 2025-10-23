// lib/pages/quiz_page.dart
import 'package:flutter/material.dart';
import '../models/quiz_model.dart';
import 'quiz_result_page.dart';

class QuizPage extends StatefulWidget {
  final String categoryId;
  final String categoryName;
  final QuizModel quiz;
  const QuizPage({
    super.key,
    required this.categoryId,
    required this.categoryName,
    required this.quiz,
  });

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final Map<String, String> _answers = {}; // questionId -> optionId
  int _current = 0;

  void _select(String questionId, String optionId) {
    setState(() {
      _answers[questionId] = optionId;
    });
  }

  void _next() {
    if (_current < widget.quiz.questions.length - 1) {
      setState(() {
        _current++;
      });
    } else {
      _finish();
    }
  }

  void _prev() {
    if (_current > 0) {
      setState(() {
        _current--;
      });
    }
  }

  void _finish() {
    // hitung skor
    int score = 0;
    final total = widget.quiz.questions.length;
    for (final q in widget.quiz.questions) {
      final a = _answers[q.id];
      if (a != null && a == q.answer) score++;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => QuizResultPage(
          categoryId: widget.categoryId,
          categoryName: widget.categoryName,
          score: score,
          total: total,
          quiz: widget.quiz,
          userAnswers: _answers,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.quiz.questions[_current];
    final progress = (_current + 1) / widget.quiz.questions.length;
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE3F2FD),
              Color(0xFFF5FBFF),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.shade100.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Icons.arrow_back,
                            color: Color(0xFF42A5F5),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.quiz.title,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1976D2),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                widget.categoryName,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF64B5F6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    // Progress Bar
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Soal ${_current + 1} dari ${widget.quiz.questions.length}",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF42A5F5),
                              ),
                            ),
                            Text(
                              "${(progress * 100).toInt()}%",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF42A5F5),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 8,
                            backgroundColor: Color(0xFFE3F2FD),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xFF42A5F5),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Question Section
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Question Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.shade100.withOpacity(0.5),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE3F2FD),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.help_outline,
                                    color: Color(0xFF42A5F5),
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    "Pertanyaan",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF64B5F6),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              q.text,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1976D2),
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      // Options
                      Text(
                        "Pilih Jawaban:",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1976D2),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...q.options.map((opt) {
                        final selected = _answers[q.id] == opt.id;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: selected 
                                  ? Color(0xFF42A5F5) 
                                  : Color(0xFFE3F2FD),
                              width: selected ? 2.5 : 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: selected 
                                    ? Colors.blue.shade100.withOpacity(0.6)
                                    : Colors.blue.shade50.withOpacity(0.3),
                                blurRadius: selected ? 12 : 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => _select(q.id, opt.id),
                              borderRadius: BorderRadius.circular(16),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        gradient: selected
                                            ? LinearGradient(
                                                colors: [
                                                  Color(0xFF42A5F5),
                                                  Color(0xFF64B5F6),
                                                ],
                                              )
                                            : null,
                                        color: selected 
                                            ? null 
                                            : Color(0xFFE3F2FD),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Text(
                                          opt.id.toUpperCase(),
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: selected 
                                                ? Colors.white 
                                                : Color(0xFF42A5F5),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Text(
                                        opt.text,
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: selected 
                                              ? FontWeight.w600 
                                              : FontWeight.w500,
                                          color: selected 
                                              ? Color(0xFF1976D2) 
                                              : Color(0xFF424242),
                                          height: 1.4,
                                        ),
                                      ),
                                    ),
                                    if (selected)
                                      Icon(
                                        Icons.check_circle,
                                        color: Color(0xFF42A5F5),
                                        size: 24,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
              
              // Navigation Buttons
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.shade100.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    if (_current > 0)
                      OutlinedButton(
                        onPressed: _prev,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Color(0xFF42A5F5),
                          side: BorderSide(color: Color(0xFF42A5F5), width: 1.5),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.arrow_back, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              "Sebelumnya",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (_current > 0) const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _answers.containsKey(q.id) ? _next : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF42A5F5),
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Color(0xFFE3F2FD),
                          disabledForegroundColor: Color(0xFF90CAF9),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _current < widget.quiz.questions.length - 1 
                                  ? "Berikutnya" 
                                  : "Selesai",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Icon(
                              _current < widget.quiz.questions.length - 1 
                                  ? Icons.arrow_forward 
                                  : Icons.check_circle_outline,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}