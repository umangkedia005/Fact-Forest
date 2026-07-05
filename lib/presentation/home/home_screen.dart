import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../data/database/mock_database.dart';
import '../widgets/bubble_wrapper.dart';
import '../parent/parent_gate.dart';
import '../child/topic_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<MockDatabase>(context);
    final activeProfile = db.activeProfile;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 1. Header (Streak, Profiles, Settings)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Active child avatar & streak indicator
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Profile Switcher Quick Dialog
                          _showProfileSwitcher(context, db);
                        },
                        child: CircleAvatar(
                          radius: 26,
                          backgroundColor: AppColors.greyCard,
                          backgroundImage: AssetImage(activeProfile.avatarAsset),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                activeProfile.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.charcoalBorder,
                                ),
                              ),
                              const Icon(Icons.arrow_drop_down),
                            ],
                          ),
                          Row(
                            children: [
                              const Text(
                                '🔥 ',
                                style: TextStyle(fontSize: 14),
                              ),
                              Text(
                                '${activeProfile.streakDays} Day Streak',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: AppColors.scienceShadow,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  // Parent gate trigger
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: BubbleWrapper(
                      backgroundColor: AppColors.white,
                      shadowColor: AppColors.charcoalBorder,
                      padding: EdgeInsets.zero,
                      borderRadius: 14,
                      shadowOffset: 4,
                      onPress: () => ParentGate.show(context),
                      child: const Center(
                        child: Icon(
                          Icons.settings,
                          color: AppColors.charcoalBorder,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // 2. Greeting Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkGrey,
                      ),
                    ),
                    Text(
                      'Fact Forest! 🌳',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: 36,
                            color: AppColors.charcoalBorder,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            
            // 3. Grid of Topic Tiles
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.0,
                  mainAxisSpacing: 16.0,
                  childAspectRatio: 0.9,
                ),
                itemCount: db.topics.length,
                itemBuilder: (context, index) {
                  final topic = db.topics[index];
                  
                  // Calculate progress for this topic
                  final topicLessons = db.getLessonsForTopic(topic.id);
                  int completedCount = 0;
                  for (var lesson in topicLessons) {
                    if (db.getLessonProgress(lesson.id) >= 1.0) {
                      completedCount++;
                    }
                  }
                  final double progress = topicLessons.isEmpty 
                      ? 0.0 
                      : completedCount / topicLessons.length;

                  return BubbleWrapper(
                    backgroundColor: topic.color,
                    shadowColor: topic.shadowColor,
                    onPress: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => TopicScreen(topic: topic),
                        ),
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Topic Icon/Illustration (using the copied design image assets)
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              topic.iconAsset,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(
                                    Icons.book_rounded,
                                    size: 48,
                                    color: AppColors.charcoalBorder,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Topic Title & Progress count
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              topic.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: AppColors.charcoalBorder,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              topicLessons.isEmpty 
                                  ? '0 lessons' 
                                  : '$completedCount/${topicLessons.length} Done',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: AppColors.charcoalBorder,
                              ),
                            ),
                            // Tiny visual indicator bar
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                height: 8,
                                color: AppColors.creamBackground,
                                child: FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: progress,
                                  child: Container(
                                    color: AppColors.charcoalBorder,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showProfileSwitcher(BuildContext context, MockDatabase db) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: BubbleWrapper(
            backgroundColor: AppColors.creamBackground,
            shadowColor: AppColors.charcoalBorder,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Switch Profiles',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                const SizedBox(height: 16),
                Column(
                  children: db.profiles.map((profile) {
                    final isCurrent = profile.id == db.activeProfileId;
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(profile.avatarAsset),
                      ),
                      title: Text(
                        profile.name,
                        style: TextStyle(
                          fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                          fontSize: 18,
                        ),
                      ),
                      trailing: isCurrent ? const Icon(Icons.check_circle, color: AppColors.biology) : null,
                      onTap: () {
                        db.setActiveProfile(profile.id);
                        Navigator.of(context).pop();
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
