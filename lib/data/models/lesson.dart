class ImageSlide {
  final String imageUrl;
  final String caption;
  final int order;

  const ImageSlide({
    required this.imageUrl,
    required this.caption,
    required this.order,
  });
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctOptionIndex;
  final String funFact;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctOptionIndex,
    required this.funFact,
  });
}

class Lesson {
  final String id;
  final String topicId;
  final String title;
  final String description;
  final int durationMinutes;
  final String ageRange;
  final String videoUrl;
  final List<ImageSlide> slides;
  final String fullText;
  final String? ttsAudioUrl;
  final QuizQuestion quiz;

  const Lesson({
    required this.id,
    required this.topicId,
    required this.title,
    required this.description,
    required this.durationMinutes,
    required this.ageRange,
    required this.videoUrl,
    required this.slides,
    required this.fullText,
    this.ttsAudioUrl,
    required this.quiz,
  });
}
