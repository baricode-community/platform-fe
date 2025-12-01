import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';
import '../../../../shared/widgets/animated_widgets.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _floatingController;
  late Animation<double> _floatingAnimation;

  @override
  void initState() {
    super.initState();
    _floatingController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _floatingAnimation = Tween<double>(begin: -10, end: 10).animate(
      CurvedAnimation(parent: _floatingController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _floatingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 1024;
    final isTablet = size.width > 768;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: size.height - kToolbarHeight),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 80 : (isTablet ? 40 : 24),
          vertical: 40,
        ),
        child: isDesktop ? _buildDesktopLayout() : _buildMobileLayout(),
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        Expanded(flex: 6, child: _buildContentSection()),
        const SizedBox(width: 60),
        Expanded(flex: 4, child: _buildIllustrationSection()),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        const SizedBox(height: 40),
        _buildContentSection(),
        const SizedBox(height: 60),
        _buildIllustrationSection(),
      ],
    );
  }

  Widget _buildContentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Animated Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.2),
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Komunitas Aktif 24/7',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Main Tagline
        AnimatedTextKit(
          animatedTexts: [
            TypewriterAnimatedText(
              AppStrings.tagline,
              textStyle: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: MediaQuery.of(context).size.width > 1024 ? 48 : 36,
                height: 1.1,
                fontWeight: FontWeight.w900,
              ),
              speed: const Duration(milliseconds: 50),
            ),
          ],
          totalRepeatCount: 1,
          displayFullTextOnTap: true,
        ),

        const SizedBox(height: 24),

        // Subtitle
        Text(
          AppStrings.subTagline,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontSize: 18,
            height: 1.6,
            color: AppColors.textSecondary,
          ),
        ),

        const SizedBox(height: 40),

        // CTA Buttons
        _buildCTAButtons(),

        const SizedBox(height: 40),

        // Stats
        _buildStatsSection(),
      ],
    );
  }

  Widget _buildCTAButtons() {
    final isMobile = MediaQuery.of(context).size.width <= 768;

    if (isMobile) {
      return Column(
        children: [
          GradientButton(
            text: AppStrings.primaryCTA,
            onPressed: () {},
            width: double.infinity,
          ),
          const SizedBox(height: 16),
          GradientButton(
            text: AppStrings.secondaryCTA,
            onPressed: () {},
            isPrimary: false,
            width: double.infinity,
          ),
        ],
      );
    }

    return Row(
      children: [
        GradientButton(text: AppStrings.primaryCTA, onPressed: () {}),
        const SizedBox(width: 16),
        GradientButton(
          text: AppStrings.secondaryCTA,
          onPressed: () {},
          isPrimary: false,
        ),
      ],
    );
  }

  Widget _buildStatsSection() {
    return Row(
      children: [
        _buildStatItem('2,500+', 'Member Aktif'),
        const SizedBox(width: 40),
        _buildStatItem('50+', 'Proyek Selesai'),
        const SizedBox(width: 40),
        _buildStatItem('100%', 'Gratis'),
      ],
    );
  }

  Widget _buildStatItem(String number, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          number,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildIllustrationSection() {
    return AnimatedBuilder(
      animation: _floatingAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatingAnimation.value),
          child: Container(
            padding: const EdgeInsets.all(40),
            child: Column(
              children: [
                // Code editor mockup
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.3),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Mock terminal header
                      Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: AppColors.error,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: AppColors.warning,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: AppColors.success,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const Spacer(),
                          const Text(
                            'baricode.js',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Mock code
                      _buildCodeLine('function', 'joinBaricode', '() {', [
                        AppColors.primary,
                        AppColors.secondary,
                        AppColors.textPrimary,
                      ]),
                      const SizedBox(height: 8),
                      _buildCodeLine(
                        '  console.log',
                        '("Welcome to Baricode!")',
                        ';',
                        [
                          AppColors.accent,
                          AppColors.warning,
                          AppColors.textPrimary,
                        ],
                      ),
                      const SizedBox(height: 8),
                      _buildCodeLine('  return', ' success', ';', [
                        AppColors.primary,
                        AppColors.success,
                        AppColors.textPrimary,
                      ]),
                      const SizedBox(height: 8),
                      _buildCodeLine('}', '', '', [AppColors.textPrimary]),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Floating meme
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.secondary.withOpacity(0.3),
                    ),
                  ),
                  child: const Text(
                    '// TODO: Belajar ngoding sambil ketawa 😂',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCodeLine(
    String part1,
    String part2,
    String part3,
    List<Color> colors,
  ) {
    return Row(
      children: [
        Text(
          part1,
          style: TextStyle(
            color: colors[0],
            fontSize: 14,
            fontFamily: 'monospace',
          ),
        ),
        Text(
          part2,
          style: TextStyle(
            color: colors.length > 1 ? colors[1] : colors[0],
            fontSize: 14,
            fontFamily: 'monospace',
          ),
        ),
        Text(
          part3,
          style: TextStyle(
            color: colors.length > 2 ? colors[2] : colors[0],
            fontSize: 14,
            fontFamily: 'monospace',
          ),
        ),
      ],
    );
  }
}
