import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../data/database/mock_database.dart';
import '../../data/models/topic.dart';
import '../widgets/bubble_wrapper.dart';
import 'lesson_screen.dart';

class TopicScreen extends StatelessWidget {
  final Topic topic;

  const TopicScreen({
    Key? key,
    required this.topic,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<MockDatabase>(context);
    final topicLessons = db.getLessonsForTopic(topic.id);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: topic.color,
        title: Text(
          topic.title,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 24,
            color: AppColors.charcoalBorder,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // Topic description banner
          SliverToBoxAdapter(
            child: Container(
              color: topic.color,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: BubbleWrapper(
                backgroundColor: AppColors.white,
                shadowColor: AppColors.charcoalBorder,
                borderRadius: 16,
                shadowOffset: 4,
                child: Text(
                  topic.description,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.charcoalBorder,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          
          // Lessons vertical list
          if (topicLessons.isEmpty)
            const SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'No lessons in this forest yet! 🌳',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkGrey,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Check back soon for new adventures.',
                      style: TextStyle(color: AppColors.darkGrey),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.all(20.0),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final lesson = topicLessons[index];
                    final double progress = db.getLessonProgress(lesson.id);
                    final bool isCompleted = progress >= 1.0;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: BubbleWrapper(
                        backgroundColor: AppColors.white,
                        shadowColor: AppColors.charcoalBorder,
                        borderRadius: 20,
                        onPress: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => LessonScreen(
                                lesson: lesson,
                                topicColor: topic.color,
                                topicShadow: topic.shadowColor,
                              ),
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            // Left part: Topic card icon/badge
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: topic.color.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: AppColors.charcoalBorder,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Image.asset(
                                  topic.iconAsset,
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => const Icon(
                                    Icons.play_circle_fill_rounded,
                                    size: 40,
                                    color: AppColors.charcoalBorder,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            // Right part: Lesson info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    lesson.title,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.charcoalBorder,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      // Age capsule
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.greyCard,
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(
                                            color: AppColors.charcoalBorder,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Text(
                                          lesson.ageRange,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.charcoalBorder,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      // Duration
                                      Icon(
                                        Icons.timer_outlined,
                                        size: 14,
                                        color: AppColors.darkGrey,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${lesson.durationMinutes} min',
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.darkGrey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Star Icon for Completion
                            Icon(
                              isCompleted ? Icons.star_rounded : Icons.star_outline_rounded,
                              color: isCompleted ? AppColors.mathematics : AppColors.greyCard,
                              size: 36,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: topicLessons.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
