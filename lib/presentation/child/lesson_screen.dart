import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import '../../core/constants/app_colors.dart';
import '../../data/database/mock_database.dart';
import '../../data/models/lesson.dart';
import '../widgets/bubble_wrapper.dart';
import '../widgets/bubble_button.dart';

class LessonScreen extends StatefulWidget {
  final Lesson lesson;
  final Color topicColor;
  final Color topicShadow;

  const LessonScreen({
    Key? key,
    required this.lesson,
    required this.topicColor,
    required this.topicShadow,
  }) : super(key: key);

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;
  int _currentSlideIndex = 0;
  double _fontSize = 18.0;
  bool _isReadingAloud = false;
  int? _selectedQuizIndex;
  bool _quizChecked = false;
  bool _quizCorrect = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);

    // Initialize Video Player
    _videoController = VideoPlayerController.networkUrl(Uri.parse(widget.lesson.videoUrl))
      ..initialize().then((_) {
        if (mounted) {
          setState(() {
            _isVideoInitialized = true;
          });
        }
      });

    // Update progress state when opening (e.g., in progress = 0.5)
    final db = Provider.of<MockDatabase>(context, listen: false);
    if (db.getLessonProgress(widget.lesson.id) < 0.5) {
      db.setLessonProgress(widget.lesson.id, 0.5);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.lesson.title,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
            child: Row(
              children: [
                _buildTabButton('🎥 Watch', 0),
                const SizedBox(width: 8),
                _buildTabButton('🖼️ Look', 1),
                const SizedBox(width: 8),
                _buildTabButton('📖 Read', 2),
                const SizedBox(width: 8),
                _buildTabButton('🧠 Play', 3),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        physics: const NeverScrollableScrollPhysics(), // Locked to tab buttons for ease of children use
        children: [
          _buildWatchTab(),
          _buildLookTab(),
          _buildReadTab(),
          _buildPlayTab(),
        ],
      ),
    );
  }

  Widget _buildTabButton(String label, int index) {
    final isSelected = _tabController.index == index;
    return Expanded(
      child: SizedBox(
        height: 48,
        child: BubbleWrapper(
          backgroundColor: isSelected ? widget.topicColor : AppColors.white,
          shadowColor: AppColors.charcoalBorder,
          padding: EdgeInsets.zero,
          borderRadius: 14,
          shadowOffset: 3,
          onPress: () {
            setState(() {
              _tabController.index = index;
            });
          },
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: AppColors.charcoalBorder,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // === 1. WATCH TAB ===
  Widget _buildWatchTab() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: BubbleWrapper(
              backgroundColor: AppColors.white,
              shadowColor: AppColors.charcoalBorder,
              padding: EdgeInsets.zero,
              borderRadius: 24,
              child: _isVideoInitialized && _videoController != null
                  ? AspectRatio(
                      aspectRatio: _videoController!.value.aspectRatio,
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          VideoPlayer(_videoController!),
                          VideoProgressIndicator(
                            _videoController!,
                            allowScrubbing: true,
                            colors: VideoProgressColors(
                              playedColor: widget.topicColor,
                              bufferedColor: AppColors.greyCard,
                              backgroundColor: Colors.transparent,
                            ),
                          ),
                        ],
                      ),
                    )
                  : const Center(
                      child: CircularProgressIndicator(color: AppColors.charcoalBorder),
                    ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 80,
                height: 60,
                child: BubbleWrapper(
                  backgroundColor: AppColors.greyCard,
                  shadowColor: AppColors.charcoalBorder,
                  padding: EdgeInsets.zero,
                  onPress: () {
                    _videoController?.seekTo(
                      _videoController!.value.position - const Duration(seconds: 10),
                    );
                  },
                  child: const Icon(Icons.replay_10_rounded, size: 28),
                ),
              ),
              const SizedBox(width: 16),
              SizedBox(
                width: 100,
                height: 70,
                child: BubbleWrapper(
                  backgroundColor: widget.topicColor,
                  shadowColor: widget.topicShadow,
                  padding: EdgeInsets.zero,
                  onPress: () {
                    setState(() {
                      if (_videoController!.value.isPlaying) {
                        _videoController?.pause();
                      } else {
                        _videoController?.play();
                      }
                    });
                  },
                  child: Icon(
                    _videoController?.value.isPlaying == true
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    size: 40,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              SizedBox(
                width: 80,
                height: 60,
                child: BubbleWrapper(
                  backgroundColor: AppColors.greyCard,
                  shadowColor: AppColors.charcoalBorder,
                  padding: EdgeInsets.zero,
                  onPress: () {
                    _videoController?.seekTo(
                      _videoController!.value.position + const Duration(seconds: 10),
                    );
                  },
                  child: const Icon(Icons.forward_10_rounded, size: 28),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // === 2. LOOK TAB ===
  Widget _buildLookTab() {
    final slides = widget.lesson.slides;
    final activeSlide = slides[_currentSlideIndex];

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Slide image
          Expanded(
            flex: 3,
            child: BubbleWrapper(
              backgroundColor: AppColors.white,
              shadowColor: AppColors.charcoalBorder,
              padding: EdgeInsets.zero,
              borderRadius: 24,
              child: Image.asset(
                activeSlide.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.image, size: 64));
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Caption bubble
          Expanded(
            flex: 2,
            child: BubbleWrapper(
              backgroundColor: AppColors.creamBackground,
              shadowColor: AppColors.charcoalBorder,
              borderRadius: 20,
              shadowOffset: 4,
              child: SingleChildScrollView(
                child: Text(
                  activeSlide.caption,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.charcoalBorder,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 80,
                height: 50,
                child: BubbleButton(
                  text: '←',
                  backgroundColor: AppColors.greyCard,
                  shadowColor: AppColors.charcoalBorder,
                  onPress: _currentSlideIndex == 0
                      ? () {}
                      : () {
                          setState(() {
                            _currentSlideIndex--;
                          });
                        },
                ),
              ),
              Text(
                'Slide ${_currentSlideIndex + 1} of ${slides.length}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(
                width: 80,
                height: 50,
                child: BubbleButton(
                  text: '→',
                  backgroundColor: widget.topicColor,
                  shadowColor: widget.topicShadow,
                  onPress: _currentSlideIndex == slides.length - 1
                      ? () {}
                      : () {
                          setState(() {
                            _currentSlideIndex++;
                          });
                        },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // === 3. READ TAB ===
  Widget _buildReadTab() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Text customization bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (_fontSize > 14) _fontSize -= 2;
                      });
                    },
                    icon: const Icon(Icons.text_fields, size: 20),
                  ),
                  const Text('Size', style: TextStyle(fontWeight: FontWeight.bold)),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (_fontSize < 30) _fontSize += 2;
                      });
                    },
                    icon: const Icon(Icons.text_fields, size: 28),
                  ),
                ],
              ),
              // Read Aloud / TTS Toggle
              SizedBox(
                height: 48,
                child: BubbleWrapper(
                  backgroundColor: _isReadingAloud ? AppColors.biology : AppColors.white,
                  shadowColor: AppColors.charcoalBorder,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  borderRadius: 14,
                  shadowOffset: 3,
                  onPress: () {
                    setState(() {
                      _isReadingAloud = !_isReadingAloud;
                    });
                  },
                  child: Row(
                    children: [
                      Icon(
                        _isReadingAloud ? Icons.volume_up_rounded : Icons.volume_mute_rounded,
                        size: 20,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _isReadingAloud ? 'Reading... 🗣️' : 'Read Aloud 🔊',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Full lesson text reader
          Expanded(
            child: BubbleWrapper(
              backgroundColor: AppColors.white,
              shadowColor: AppColors.charcoalBorder,
              borderRadius: 24,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_isReadingAloud)
                      Container(
                        padding: const EdgeInsets.all(8),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: AppColors.biology.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          children: [
                            Text('🗣️ ', style: TextStyle(fontSize: 16)),
                            Expanded(
                              child: Text(
                                'Sentence highlighting is active. Read along with the audio!',
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    Text(
                      widget.lesson.fullText,
                      style: TextStyle(
                        fontSize: _fontSize,
                        height: 1.6,
                        fontWeight: FontWeight.w600,
                        color: AppColors.charcoalBorder,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // === 4. PLAY TAB (QUIZ) ===
  Widget _buildPlayTab() {
    final quiz = widget.lesson.quiz;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            '🧠 Quick Quiz Challenge!',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.darkGrey),
          ),
          const SizedBox(height: 12),
          Text(
            quiz.question,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: AppColors.charcoalBorder,
            ),
          ),
          const SizedBox(height: 24),
          // Quiz Options
          ...List.generate(quiz.options.length, (index) {
            final optionText = quiz.options[index];
            final isSelected = _selectedQuizIndex == index;

            Color btnColor = AppColors.white;
            if (isSelected) {
              btnColor = _quizChecked
                  ? (_quizCorrect ? AppColors.biology : AppColors.science)
                  : widget.topicColor;
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: SizedBox(
                height: 60,
                child: BubbleWrapper(
                  backgroundColor: btnColor,
                  shadowColor: AppColors.charcoalBorder,
                  borderRadius: 16,
                  shadowOffset: 4,
                  onPress: _quizChecked
                      ? null
                      : () {
                          setState(() {
                            _selectedQuizIndex = index;
                          });
                        },
                  child: Row(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppColors.greyCard,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.charcoalBorder, width: 2),
                        ),
                        child: Center(
                          child: Text(
                            String.fromCharCode(65 + index), // A, B, C
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        optionText,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const Spacer(),
          // Result Fact Box
          if (_quizChecked)
            BubbleWrapper(
              backgroundColor: _quizCorrect ? AppColors.biology.withOpacity(0.3) : AppColors.science.withOpacity(0.3),
              shadowColor: AppColors.charcoalBorder,
              borderRadius: 16,
              shadowOffset: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _quizCorrect ? '🎉 Correct! Fun Fact:' : '😅 Keep Learning! Fun Fact:',
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    quiz.funFact,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 16),
          // Check/Next Button
          SizedBox(
            height: 60,
            child: _quizChecked
                ? BubbleButton(
                    text: 'Complete Lesson 🏆',
                    backgroundColor: AppColors.mathematics,
                    shadowColor: AppColors.mathematicsShadow,
                    onPress: () {
                      // Complete progress, save and go back
                      final db = Provider.of<MockDatabase>(context, listen: false);
                      db.setLessonProgress(widget.lesson.id, 1.0);
                      
                      // Show congrats snackbar/dialog
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Awesome job! You earned a star! ⭐'),
                          backgroundColor: AppColors.biology,
                        ),
                      );
                      Navigator.of(context).pop();
                    },
                  )
                : BubbleButton(
                    text: 'Check Answer',
                    backgroundColor: widget.topicColor,
                    shadowColor: widget.topicShadow,
                    onPress: _selectedQuizIndex == null
                        ? () {}
                        : () {
                            setState(() {
                              _quizChecked = true;
                              _quizCorrect = _selectedQuizIndex == quiz.correctOptionIndex;
                            });
                          },
                  ),
          ),
        ],
      ),
    );
  }
}
