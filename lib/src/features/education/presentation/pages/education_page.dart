import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

/// Modèle pour une question de quiz
class QuizQuestion {
  final String question;
  final Color color;
  final List<String> options;
  final String correctAnswer;

  QuizQuestion({
    required this.question,
    required this.color,
    required this.options,
    required this.correctAnswer,
  });
}

/// Page Éducation avec quiz interactif sur les couleurs
class EducationPage extends StatefulWidget {
  const EducationPage({super.key});

  @override
  State<EducationPage> createState() => _EducationPageState();
}

class _EducationPageState extends State<EducationPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  String? _selectedAnswer;
  bool _hasAnswered = false;
  int _currentLevel = 1;

  // Tous les niveaux de quiz
  final List<List<QuizQuestion>> _allLevels = [
    // Niveau 1: Formes cercles avec couleurs de base
    [
      QuizQuestion(
        question: 'Quelle est la couleur du cercle ?',
        color: const Color(0xFFFF5252), // Rouge
        options: ['Rouge', 'Vert', 'Bleu'],
        correctAnswer: 'Rouge',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du cercle ?',
        color: const Color(0xFF4CAF50), // Vert
        options: ['Rouge', 'Vert', 'Bleu'],
        correctAnswer: 'Vert',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du cercle ?',
        color: const Color(0xFF2196F3), // Bleu
        options: ['Rouge', 'Vert', 'Bleu'],
        correctAnswer: 'Bleu',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du cercle ?',
        color: const Color(0xFFFFEB3B), // Jaune
        options: ['Jaune', 'Orange', 'Rose'],
        correctAnswer: 'Jaune',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du cercle ?',
        color: const Color(0xFF9C27B0), // Violet
        options: ['Violet', 'Rose', 'Marron'],
        correctAnswer: 'Violet',
      ),
    ],
    // Niveau 2: Triangles avec couleurs secondaires
    [
      QuizQuestion(
        question: 'Quelle est la couleur du triangle ?',
        color: const Color(0xFFFF9800), // Orange
        options: ['Orange', 'Rouge', 'Jaune'],
        correctAnswer: 'Orange',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du triangle ?',
        color: const Color(0xFFE91E63), // Rose
        options: ['Rose', 'Rouge', 'Violet'],
        correctAnswer: 'Rose',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du triangle ?',
        color: const Color(0xFF00BCD4), // Cyan
        options: ['Cyan', 'Bleu', 'Vert'],
        correctAnswer: 'Cyan',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du triangle ?',
        color: const Color(0xFF795548), // Marron
        options: ['Marron', 'Gris', 'Noir'],
        correctAnswer: 'Marron',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du triangle ?',
        color: const Color(0xFF9E9E9E), // Gris
        options: ['Gris', 'Noir', 'Blanc'],
        correctAnswer: 'Gris',
      ),
    ],
    // Niveau 3: Carrés avec couleurs complexes
    [
      QuizQuestion(
        question: 'Quelle est la couleur du carré ?',
        color: const Color(0xFF3F51B5), // Indigo
        options: ['Indigo', 'Bleu', 'Violet'],
        correctAnswer: 'Indigo',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du carré ?',
        color: const Color(0xFF009688), // Turquoise
        options: ['Turquoise', 'Vert', 'Cyan'],
        correctAnswer: 'Turquoise',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du carré ?',
        color: const Color(0xFFCDDC39), // Citron
        options: ['Citron', 'Jaune', 'Vert'],
        correctAnswer: 'Citron',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du carré ?',
        color: const Color(0xFFFF5722), // Orange foncé
        options: ['Orange foncé', 'Rouge', 'Marron'],
        correctAnswer: 'Orange foncé',
      ),
      QuizQuestion(
        question: 'Quelle est la couleur du carré ?',
        color: const Color(0xFF607D8B), // Bleu gris
        options: ['Bleu gris', 'Gris', 'Bleu'],
        correctAnswer: 'Bleu gris',
      ),
    ],
  ];

  List<QuizQuestion> get _questions => _allLevels[_currentLevel - 1];

  void _checkAnswer(String answer) {
    if (_hasAnswered) return;

    setState(() {
      _selectedAnswer = answer;
      _hasAnswered = true;
      
      if (answer == _questions[_currentQuestionIndex].correctAnswer) {
        _score++;
      }
    });

    // Passer à la question suivante après 1.5 secondes
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (_currentQuestionIndex < _questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _selectedAnswer = null;
          _hasAnswered = false;
        });
      } else {
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    final bool canGoToNextLevel = _currentLevel < _allLevels.length;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Niveau $_currentLevel terminé !',
          style: const TextStyle(fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _score >= _questions.length * 0.7
                  ? Icons.emoji_events
                  : Icons.thumb_up,
              size: 64,
              color: _score >= _questions.length * 0.7
                  ? Colors.amber
                  : AppColors.primaryDark,
            ),
            const SizedBox(height: 16),
            Text(
              'Votre score : $_score / ${_questions.length}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              _score >= _questions.length * 0.7
                  ? 'Excellent travail !'
                  : 'Continuez à pratiquer !',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
        actions: [
          if (canGoToNextLevel)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    _currentLevel++;
                    _currentQuestionIndex = 0;
                    _score = 0;
                    _selectedAnswer = null;
                    _hasAnswered = false;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text(
                  'Passer au niveau suivant',
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ),
          if (!canGoToNextLevel)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                ),
                child: const Text('Retour à l\'accueil'),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildShape(Color color) {
    // Niveau 1: Cercle, Niveau 2: Triangle, Niveau 3: Carré
    if (_currentLevel == 1) {
      return Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
      );
    } else if (_currentLevel == 2) {
      return CustomPaint(
        size: const Size(200, 200),
        painter: TrianglePainter(color),
      );
    } else {
      return Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];
    
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Éducation',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Score: $_score',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Indicateur de progression
              Text(
                'Question ${_currentQuestionIndex + 1} sur ${_questions.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Zone d'affichage de la couleur
              Container(
                height: 300,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: _buildShape(currentQuestion.color),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Question
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: AppColors.primaryDark),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        currentQuestion.question,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Options de réponse
              ...currentQuestion.options.map((option) {
                final isSelected = _selectedAnswer == option;
                final isCorrect = option == currentQuestion.correctAnswer;
                final showResult = _hasAnswered;
                
                Color buttonColor = Colors.white;
                Color textColor = Colors.black87;
                
                if (showResult) {
                  if (isSelected) {
                    buttonColor = isCorrect ? Colors.green : Colors.red;
                    textColor = Colors.white;
                  } else if (isCorrect) {
                    buttonColor = Colors.green;
                    textColor = Colors.white;
                  }
                }
                
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SizedBox(
                    height: 60,
                    child: ElevatedButton(
                      onPressed: showResult ? null : () => _checkAnswer(option),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor,
                        foregroundColor: textColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(
                            color: showResult
                                ? buttonColor
                                : Colors.grey[300]!,
                            width: 1,
                          ),
                        ),
                        disabledBackgroundColor: buttonColor,
                        disabledForegroundColor: textColor,
                      ),
                      child: Text(
                        option,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: textColor,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

/// Painter personnalisé pour dessiner un triangle
class TrianglePainter extends CustomPainter {
  final Color color;

  TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(size.width / 2, 0); // Point du haut
    path.lineTo(0, size.height); // Point en bas à gauche
    path.lineTo(size.width, size.height); // Point en bas à droite
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(TrianglePainter oldDelegate) => oldDelegate.color != color;
}
