import 'package:flutter/material.dart';
import '../models/topic.dart';
import '../models/lesson.dart';
import '../models/profile.dart';
import '../../core/constants/app_colors.dart';

class MockDatabase extends ChangeNotifier {
  // Active profiles managed under one parent account
  List<ChildProfile> _profiles = [
    const ChildProfile(
      id: 'p1',
      name: 'Oliver',
      avatarAsset: 'assets/mascot/app_mascot.png',
      ageGroup: 'Ages 5-7',
      dailyLimitMinutes: 45,
      unlockedBadges: ['Space Cadet', 'Myth Master'],
      streakDays: 3,
    ),
    const ChildProfile(
      id: 'p2',
      name: 'Emma',
      avatarAsset: 'assets/mascot/app_mascot.png',
      ageGroup: 'Ages 8-10',
      dailyLimitMinutes: 60,
      unlockedBadges: ['Eco Explorer'],
      streakDays: 1,
    ),
  ];

  late String _activeProfileId;

  // Track progress: Map<profileId, Map<lessonId, ProgressRecord>>
  final Map<String, Map<String, double>> _progressMap = {
    'p1': {
      'l_space_1': 1.0,
      'l_bio_1': 0.5,
    },
    'p2': {
      'l_space_1': 0.8,
      'l_myth_1': 1.0,
    }
  };

  MockDatabase() {
    _activeProfileId = _profiles.first.id;
  }

  List<ChildProfile> get profiles => _profiles;
  String get activeProfileId => _activeProfileId;
  ChildProfile get activeProfile => _profiles.firstWhere((p) => p.id == _activeProfileId);

  void setActiveProfile(String id) {
    _activeProfileId = id;
    notifyListeners();
  }

  void updateProfileLimit(String profileId, int minutes) {
    _profiles = _profiles.map((p) {
      if (p.id == profileId) {
        return p.copyWith(dailyLimitMinutes: minutes);
      }
      return p;
    }).toList();
    notifyListeners();
  }

  // Get progress percentage for a lesson
  double getLessonProgress(String lessonId) {
    return _progressMap[activeProfileId]?[lessonId] ?? 0.0;
  }

  // Set lesson progress
  void setLessonProgress(String lessonId, double progress) {
    if (!_progressMap.containsKey(activeProfileId)) {
      _progressMap[activeProfileId] = {};
    }
    _progressMap[activeProfileId]![lessonId] = progress;
    notifyListeners();
  }

  // Fetch topics
  final List<Topic> topics = [
    const Topic(
      id: 'biology',
      title: 'Biology',
      description: 'Explore the amazing wonders of plants, animals, and ecosystems!',
      color: AppColors.biology,
      shadowColor: AppColors.biologyShadow,
      iconAsset: 'assets/images/fiction.png', // Fallback/use custom
    ),
    const Topic(
      id: 'mythology',
      title: 'Mythology',
      description: 'Journey through historical legends, gods, and epic tales!',
      color: AppColors.mythology,
      shadowColor: AppColors.mythologyShadow,
      iconAsset: 'assets/images/fiction.png',
    ),
    const Topic(
      id: 'science',
      title: 'Science',
      description: 'Discover atoms, molecules, physics, and the natural world!',
      color: AppColors.science,
      shadowColor: AppColors.scienceShadow,
      iconAsset: 'assets/images/space.png',
    ),
    const Topic(
      id: 'fiction',
      title: 'Fiction',
      description: 'Diving into storytelling, creative writing, and literature!',
      color: AppColors.fiction,
      shadowColor: AppColors.fictionShadow,
      iconAsset: 'assets/images/fiction.png', // Designed image
    ),
    const Topic(
      id: 'space',
      title: 'Space',
      description: 'Journey to the stars, planets, and galaxies beyond!',
      color: AppColors.space,
      shadowColor: AppColors.spaceShadow,
      iconAsset: 'assets/images/space.png', // Designed image
    ),
    const Topic(
      id: 'mathematics',
      title: 'Mathematics',
      description: 'Crack equations, understand geometry, and count logic puzzles!',
      color: AppColors.mathematics,
      shadowColor: AppColors.mathematicsShadow,
      iconAsset: 'assets/images/space.png',
    ),
  ];

  // List of preloaded lessons
  final List<Lesson> lessons = [
    const Lesson(
      id: 'l_space_1',
      topicId: 'space',
      title: 'The Great Red Spot of Jupiter',
      description: 'Learn about the giant, swirling storm on Jupiter that has been raging for hundreds of years.',
      durationMinutes: 10,
      ageRange: '5-12 years',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4', // Safe mock video URL
      slides: [
        ImageSlide(
          imageUrl: 'assets/images/space.png',
          caption: 'Jupiter is the largest planet in our solar system, and it has a giant red storm!',
          order: 1,
        ),
        ImageSlide(
          imageUrl: 'assets/images/space.png',
          caption: 'This red storm is called the Great Red Spot. It is wider than our entire Earth!',
          order: 2,
        ),
        ImageSlide(
          imageUrl: 'assets/images/space.png',
          caption: 'Space probes like Voyager and Juno have flown past Jupiter to take close-up pictures.',
          order: 3,
        ),
      ],
      fullText: 'Jupiter is a giant ball of gas, mostly hydrogen and helium. Inside this gas giant, there is a giant storm called the Great Red Spot. It has been active for at least 300 years! Winds in this storm can reach up to 400 miles per hour. That is much faster than any hurricane ever recorded on Earth! The storm is red because of chemicals like sulfur and phosphorus interacting with sunlight high in Jupiter\'s atmosphere.',
      quiz: QuizQuestion(
        question: 'What is the Great Red Spot on Jupiter?',
        options: ['A giant red mountain', 'A swirling stormy hurricane', 'A giant red lake'],
        correctOptionIndex: 1,
        funFact: 'The Great Red Spot is so huge that you could fit two Earths side-by-side inside it!',
      ),
    ),
    const Lesson(
      id: 'l_fiction_1',
      topicId: 'fiction',
      title: 'Secrets of Storytelling',
      description: 'Uncover how writers build worlds, characters, and epic plots to capture our imaginations.',
      durationMinutes: 8,
      ageRange: '6-12 years',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      slides: [
        ImageSlide(
          imageUrl: 'assets/images/fiction.png',
          caption: 'Every great story starts with an idea and a main character called a protagonist.',
          order: 1,
        ),
        ImageSlide(
          imageUrl: 'assets/images/fiction.png',
          caption: 'Stories usually have a conflict or obstacle that the hero needs to overcome.',
          order: 2,
        ),
      ],
      fullText: 'Storytellers use elements like plot, theme, characters, and setting to create worlds. A story starts by introducing a character and setting the scene. Soon, something changes—this is the conflict! The character must solve a mystery, run an errand, or escape danger. The highest point of excitement is called the climax, which leads to a happy or learning resolution.',
      quiz: QuizQuestion(
        question: 'What is the main character in a story called?',
        options: ['The Antagonist', 'The Protagonist', 'The Narrator'],
        correctOptionIndex: 1,
        funFact: 'Some of the oldest stories were written on clay tablets thousands of years ago!',
      ),
    ),
  ];

  // Get lessons filtered by topic
  List<Lesson> getLessonsForTopic(String topicId) {
    return lessons.where((l) => l.topicId == topicId).toList();
  }
}
