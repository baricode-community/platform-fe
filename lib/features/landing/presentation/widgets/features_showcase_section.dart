import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';
import '../../../../shared/widgets/animated_widgets.dart';

class FeaturesShowcaseSection extends StatelessWidget {
  const FeaturesShowcaseSection({super.key});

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
            AppStrings.mainFeatures,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: isDesktop ? 36 : 28,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          Text(
            'Fitur-fitur keren yang akan mendukung perjalanan coding kamu',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 60),

          // Features Grid
          AnimationLimiter(
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isDesktop ? 3 : (isTablet ? 2 : 1),
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: isDesktop ? 1.0 : (isTablet ? 0.9 : 1.1),
              ),
              itemCount: _features.length,
              itemBuilder: (context, index) {
                final feature = _features[index];
                return AnimationConfiguration.staggeredGrid(
                  position: index,
                  duration: const Duration(milliseconds: 600),
                  columnCount: isDesktop ? 3 : (isTablet ? 2 : 1),
                  child: SlideAnimation(
                    verticalOffset: 50,
                    child: FadeInAnimation(
                      child: FeatureShowcaseCard(
                        icon: feature.icon,
                        title: feature.title,
                        description: feature.description,
                        gradient: feature.gradient,
                        examples: feature.examples,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  static final List<FeatureItem> _features = [
    FeatureItem(
      icon: Icons.calendar_today,
      title: AppStrings.dailyCommit,
      description: AppStrings.dailyCommitDesc,
      gradient: const LinearGradient(
        colors: [AppColors.primary, AppColors.secondary],
      ),
      examples: [
        'Streak 30 hari 🔥',
        'Progress tracking',
        'Achievement badges',
      ],
    ),
    FeatureItem(
      icon: Icons.book,
      title: AppStrings.codeJournal,
      description: AppStrings.codeJournalDesc,
      gradient: const LinearGradient(
        colors: [AppColors.accent, AppColors.success],
      ),
      examples: ['Learning notes', 'Code snippets', 'Personal growth'],
    ),
    FeatureItem(
      icon: Icons.emoji_events,
      title: AppStrings.miniHackathon,
      description: AppStrings.miniHackathonDesc,
      gradient: const LinearGradient(
        colors: [AppColors.warning, AppColors.error],
      ),
      examples: ['Monthly contests', 'Team building', 'Real prizes'],
    ),
    FeatureItem(
      icon: Icons.code,
      title: AppStrings.openPlayground,
      description: AppStrings.openPlaygroundDesc,
      gradient: const LinearGradient(
        colors: [AppColors.secondary, AppColors.primary],
      ),
      examples: ['Code review', 'Live feedback', 'Peer learning'],
    ),
    FeatureItem(
      icon: Icons.group,
      title: AppStrings.collabProject,
      description: AppStrings.collabProjectDesc,
      gradient: const LinearGradient(
        colors: [AppColors.success, AppColors.accent],
      ),
      examples: ['Open source', 'Team projects', 'Portfolio building'],
    ),
    FeatureItem(
      icon: Icons.forum,
      title: AppStrings.qaForum,
      description: AppStrings.qaForumDesc,
      gradient: const LinearGradient(
        colors: [AppColors.info, AppColors.secondary],
      ),
      examples: ['Quick answers', 'Expert help', 'Friendly community'],
    ),
  ];
}

class FeatureItem {
  final IconData icon;
  final String title;
  final String description;
  final Gradient gradient;
  final List<String> examples;

  FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.gradient,
    required this.examples,
  });
}

class FeatureShowcaseCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final Gradient gradient;
  final List<String> examples;

  const FeatureShowcaseCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.gradient,
    required this.examples,
  });

  @override
  State<FeatureShowcaseCard> createState() => _FeatureShowcaseCardState();
}

class _FeatureShowcaseCardState extends State<FeatureShowcaseCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;

  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.02,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Transform.rotate(
            angle: _rotationAnimation.value,
            child: MouseRegion(
              onEnter: (_) {
                setState(() => _isHovered = true);
                _controller.forward();
              },
              onExit: (_) {
                setState(() => _isHovered = false);
                _controller.reverse();
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: _isHovered
                        ? AppColors.primary.withOpacity(0.5)
                        : AppColors.primary.withOpacity(0.2),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: _isHovered ? 20 : 10,
                      offset: Offset(0, _isHovered ? 10 : 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with gradient background
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: widget.gradient,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(24),
                          topRight: Radius.circular(24),
                        ),
                      ),
                      child: Icon(
                        widget.icon,
                        size: 32,
                        color: AppColors.textPrimary,
                      ),
                    ),

                    // Content
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.title,
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              widget.description,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    height: 1.5,
                                    color: AppColors.textSecondary,
                                  ),
                            ),

                            const SizedBox(height: 16),

                            // Examples
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: widget.examples
                                  .map(
                                    (example) => Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.surface,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: AppColors.primary.withOpacity(
                                            0.3,
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        example,
                                        style: const TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
