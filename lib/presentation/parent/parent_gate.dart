import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../widgets/bubble_wrapper.dart';
import 'parent_controls_screen.dart';

class ParentGate {
  static void show(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const ParentGateDialog(),
    );
  }
}

class ParentGateDialog extends StatefulWidget {
  const ParentGateDialog({Key? key}) : super(key: key);

  @override
  State<ParentGateDialog> createState() => _ParentGateDialogState();
}

class _ParentGateDialogState extends State<ParentGateDialog> {
  late int num1;
  late int num2;
  late int correctAnswer;
  late List<int> options;

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    final random = Random();
    num1 = random.nextInt(10) + 5; // 5 to 14
    num2 = random.nextInt(9) + 2;  // 2 to 10
    correctAnswer = num1 + num2;

    final wrong1 = correctAnswer + random.nextInt(3) + 1;
    final wrong2 = correctAnswer - random.nextInt(3) - 1;

    options = [correctAnswer, wrong1, wrong2];
    options.shuffle();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: BubbleWrapper(
        backgroundColor: AppColors.creamBackground,
        shadowColor: AppColors.charcoalBorder,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 24),
                Text(
                  'Parents Portal 🔒',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                )
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Please solve this equation to unlock parental controls:',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            Text(
              '$num1 + $num2 = ?',
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                color: AppColors.charcoalBorder,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: options.map((option) {
                return SizedBox(
                  width: 80,
                  height: 60,
                  child: BubbleWrapper(
                    backgroundColor: AppColors.white,
                    shadowColor: AppColors.charcoalBorder,
                    padding: EdgeInsets.zero,
                    borderRadius: 16,
                    shadowOffset: 4,
                    onPress: () {
                      if (option == correctAnswer) {
                        Navigator.of(context).pop(); // Close dialog
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ParentControlsScreen(),
                          ),
                        );
                      } else {
                        // Wrong answer: generate new question and show snackbar
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Oops, try again! Are you a parent? 🤔'),
                            backgroundColor: AppColors.scienceShadow,
                          ),
                        );
                        setState(() {
                          _generateQuestion();
                        });
                      }
                    },
                    child: Center(
                      child: Text(
                        '$option',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.charcoalBorder,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
