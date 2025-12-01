import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';

class MemeHallSection extends StatefulWidget {
  const MemeHallSection({super.key});

  @override
  State<MemeHallSection> createState() => _MemeHallSectionState();
}

class _MemeHallSectionState extends State<MemeHallSection>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late PageController _pageController;
  int _currentMemeIndex = 0;

  final List<MemeItem> _memes = [
    MemeItem(
      text: 'Ketika kode jalan di komputer sendiri\ntapi error di production',
      emoji: '🤔',
      color: AppColors.warning,
    ),
    MemeItem(
      text: 'Stack Overflow adalah\nteman terbaik developer',
      emoji: '📚',
      color: AppColors.info,
    ),
    MemeItem(
      text:
          'Debugging is like being detective\nin crime movie where you are\nalso the murderer',
      emoji: '🕵️',
      color: AppColors.error,
    ),
    MemeItem(
      text: 'It works on my machine 🤷‍♂️',
      emoji: '💻',
      color: AppColors.success,
    ),
    MemeItem(text: 'Kopi + Kode = ❤️', emoji: '☕', color: AppColors.accent),
  ];

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();

    _pageController = PageController();

    // Auto-rotate memes
    Future.delayed(const Duration(seconds: 2), _startMemeRotation);
  }

  void _startMemeRotation() {
    if (!mounted) return;

    Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        _currentMemeIndex = (_currentMemeIndex + 1) % _memes.length;
      });

      _pageController.animateToPage(
        _currentMemeIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 1024;
    final isTablet = size.width > 768;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : (isTablet ? 40 : 24),
        vertical: 80,
      ),
      child: Column(
        children: [
          // Section Title with emoji animation
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _rotationController,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _rotationController.value * 2 * pi,
                    child: const Text('😂', style: TextStyle(fontSize: 32)),
                  );
                },
              ),
              const SizedBox(width: 16),
              Text(
                AppStrings.memeCodingHall,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: isDesktop ? 36 : 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 16),
              AnimatedBuilder(
                animation: _rotationController,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: -_rotationController.value * 2 * pi,
                    child: const Text('🤣', style: TextStyle(fontSize: 32)),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            'Karena ngoding tanpa humor itu seperti kopi tanpa gula',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 60),

          // Meme Display
          SizedBox(
            height: 300,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentMemeIndex = index;
                });
              },
              itemCount: _memes.length,
              itemBuilder: (context, index) {
                return _buildMemeCard(
                  _memes[index],
                  index == _currentMemeIndex,
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // Meme indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_memes.length, (index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: index == _currentMemeIndex ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: index == _currentMemeIndex
                      ? AppColors.primary
                      : AppColors.primary.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),

          const SizedBox(height: 40),

          // Upload meme button
          ElevatedButton.icon(
            onPressed: () {
              _showMemeUploadDialog(context);
            },
            icon: const Icon(Icons.add_photo_alternate),
            label: const Text('Upload Meme Kamu!'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.secondary,
              foregroundColor: AppColors.textPrimary,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemeCard(MemeItem meme, bool isActive) {
    return AnimatedScale(
      scale: isActive ? 1.0 : 0.9,
      duration: const Duration(milliseconds: 300),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: meme.color.withOpacity(0.3), width: 2),
          boxShadow: [
            BoxShadow(
              color: meme.color.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(meme.emoji, style: const TextStyle(fontSize: 48)),

            const SizedBox(height: 24),

            Text(
              meme.text,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: meme.color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite, color: meme.color, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    '${Random().nextInt(100) + 50} likes',
                    style: TextStyle(
                      color: meme.color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMemeUploadDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: const Text(
          'Upload Meme Coding',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Punya meme coding yang lucu? Share dengan komunitas!',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            SizedBox(height: 16),
            Text(
              '🎉 Coming Soon! 🎉',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}

class MemeItem {
  final String text;
  final String emoji;
  final Color color;

  MemeItem({required this.text, required this.emoji, required this.color});
}
