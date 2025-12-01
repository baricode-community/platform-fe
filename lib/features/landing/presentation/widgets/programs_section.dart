import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';

class ProgramsSection extends StatelessWidget {
  const ProgramsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 1024;
    final isTablet = size.width > 768;

    return Container(
      width: double.infinity,
      color: AppColors.surface.withOpacity(0.3),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : (isTablet ? 40 : 24),
        vertical: 80,
      ),
      child: Column(
        children: [
          // Section Title
          Text(
            AppStrings.popularPrograms,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: isDesktop ? 36 : 28,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          Text(
            'Program-program seru yang bisa kamu ikuti bersama komunitas',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 60),

          // Programs List
          AnimationLimiter(
            child: Column(
              children: AnimationConfiguration.toStaggeredList(
                duration: const Duration(milliseconds: 600),
                childAnimationBuilder: (widget) => SlideAnimation(
                  horizontalOffset: 50.0,
                  child: FadeInAnimation(child: widget),
                ),
                children: _programs.asMap().entries.map((entry) {
                  int index = entry.key;
                  ProgramItem program = entry.value;
                  bool isEven = index % 2 == 0;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 32),
                    child: isDesktop
                        ? _buildDesktopProgramCard(program, isEven)
                        : _buildMobileProgramCard(program),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopProgramCard(ProgramItem program, bool isEven) {
    return Row(
      children: [
        if (isEven) ...[
          Expanded(flex: 5, child: _buildProgramContent(program)),
          const SizedBox(width: 60),
          Expanded(flex: 4, child: _buildProgramVisual(program)),
        ] else ...[
          Expanded(flex: 4, child: _buildProgramVisual(program)),
          const SizedBox(width: 60),
          Expanded(flex: 5, child: _buildProgramContent(program)),
        ],
      ],
    );
  }

  Widget _buildMobileProgramCard(ProgramItem program) {
    return Column(
      children: [
        _buildProgramVisual(program),
        const SizedBox(height: 24),
        _buildProgramContent(program),
      ],
    );
  }

  Widget _buildProgramContent(ProgramItem program) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: program.color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: program.color.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'GRATIS',
                style: TextStyle(
                  color: AppColors.success,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.verified, color: program.color, size: 16),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Title
        Text(
          program.title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),

        const SizedBox(height: 12),

        // Description
        Text(
          program.description,
          style: const TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
            height: 1.6,
          ),
        ),

        const SizedBox(height: 20),

        // Features
        Column(
          children: program.features
              .map(
                (feature) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: program.color, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          feature,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),

        const SizedBox(height: 24),

        // CTA Button
        ElevatedButton.icon(
          onPressed: () {},
          icon: Icon(program.icon),
          label: Text(program.ctaText),
          style: ElevatedButton.styleFrom(
            backgroundColor: program.color,
            foregroundColor: AppColors.textPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildProgramVisual(ProgramItem program) {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: program.color.withOpacity(0.3)),
      ),
      child: Stack(
        children: [
          // Background pattern
          Positioned.fill(
            child: CustomPaint(painter: ProgramPatternPainter(program.color)),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: program.color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(program.icon, color: program.color, size: 40),
                ),

                const SizedBox(height: 20),

                Text(
                  program.schedule,
                  style: TextStyle(
                    color: program.color,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                Text(
                  '${program.participants}+ participants',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static final List<ProgramItem> _programs = [
    ProgramItem(
      icon: Icons.calendar_view_week,
      title: AppStrings.weeklyLearn,
      description:
          'Sesi belajar rutin setiap minggu dengan topik yang berbeda-beda. Diskusi interaktif dan praktik langsung.',
      features: [
        'Live coding session',
        'Q&A dengan mentor',
        'Material recording',
        'Certificate',
      ],
      schedule: 'Setiap Sabtu, 14:00 WIB',
      participants: 150,
      ctaText: 'Join Session',
      color: AppColors.primary,
    ),
    ProgramItem(
      icon: Icons.emoji_events,
      title: AppStrings.challenge30Days,
      description:
          'Challenge coding selama 30 hari berturut-turut. Tingkatkan skill dan konsistensi belajar kamu!',
      features: [
        'Daily coding problem',
        'Progress tracking',
        'Leaderboard',
        'Achievement badges',
      ],
      schedule: 'Setiap hari selama 1 bulan',
      participants: 500,
      ctaText: 'Start Challenge',
      color: AppColors.warning,
    ),
    ProgramItem(
      icon: Icons.work_outline,
      title: AppStrings.interviewTryout,
      description:
          'Simulasi interview untuk posisi developer. Persiapkan diri untuk wawancara kerja impian!',
      features: [
        'Technical interview',
        'Code review',
        'Feedback detail',
        'Tips & tricks',
      ],
      schedule: 'Setiap Minggu ke-2',
      participants: 200,
      ctaText: 'Book Interview',
      color: AppColors.success,
    ),
    ProgramItem(
      icon: Icons.voice_chat,
      title: AppStrings.voiceChatLearn,
      description:
          'Belajar sambil ngobrol via voice chat atau livestream. Lebih personal dan interaktif.',
      features: [
        'Voice chat session',
        'Screen sharing',
        'Real-time help',
        'Casual atmosphere',
      ],
      schedule: 'Setiap Selasa & Kamis',
      participants: 80,
      ctaText: 'Join Voice Chat',
      color: AppColors.secondary,
    ),
    ProgramItem(
      icon: Icons.code,
      title: AppStrings.monthlyHackathon,
      description:
          'Kompetisi membuat proyek dalam waktu terbatas. Adu kreatifitas dan skill coding!',
      features: ['Team formation', 'Mentoring', 'Judging panel', 'Cash prizes'],
      schedule: 'Setiap akhir bulan',
      participants: 300,
      ctaText: 'Register Now',
      color: AppColors.accent,
    ),
  ];
}

class ProgramItem {
  final IconData icon;
  final String title;
  final String description;
  final List<String> features;
  final String schedule;
  final int participants;
  final String ctaText;
  final Color color;

  ProgramItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.features,
    required this.schedule,
    required this.participants,
    required this.ctaText,
    required this.color,
  });
}

class ProgramPatternPainter extends CustomPainter {
  final Color color;

  ProgramPatternPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final path = Path();

    // Create geometric pattern
    for (int i = 0; i < 5; i++) {
      final y = (size.height / 4) * i;
      path.moveTo(0, y);
      path.lineTo(size.width, y);
    }

    for (int i = 0; i < 5; i++) {
      final x = (size.width / 4) * i;
      path.moveTo(x, 0);
      path.lineTo(x, size.height);
    }

    canvas.drawPath(path, paint);

    // Add some circles
    final circlePaint = Paint()
      ..color = color.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width * 0.2, size.height * 0.3),
      30,
      circlePaint,
    );

    canvas.drawCircle(
      Offset(size.width * 0.8, size.height * 0.7),
      20,
      circlePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
