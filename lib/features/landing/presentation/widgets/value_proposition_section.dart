import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';
import '../../../../shared/widgets/animated_widgets.dart';

class ValuePropositionSection extends StatelessWidget {
  const ValuePropositionSection({super.key});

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
          // Section Title
          Text(
            AppStrings.whyBaricode,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: isDesktop ? 36 : 28,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 60),

          // Value Propositions Grid
          AnimationLimiter(
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isDesktop ? 3 : (isTablet ? 2 : 1),
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: isDesktop ? 1.2 : (isTablet ? 1.1 : 1.3),
              ),
              itemCount: _valuePropositions.length,
              itemBuilder: (context, index) {
                final item = _valuePropositions[index];
                return AnimationConfiguration.staggeredGrid(
                  position: index,
                  duration: const Duration(milliseconds: 600),
                  columnCount: isDesktop ? 3 : (isTablet ? 2 : 1),
                  child: ScaleAnimation(
                    child: FadeInAnimation(
                      child: ValuePropositionCard(
                        icon: item.icon,
                        title: item.title,
                        description: item.description,
                        color: item.color,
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

  static final List<ValuePropositionItem> _valuePropositions = [
    ValuePropositionItem(
      icon: Icons.school_outlined,
      title: AppStrings.freeLearn,
      description:
          'Semua materi, tutorial, dan mentoring 100% gratis. Tanpa biaya tersembunyi atau subscription.',
      color: AppColors.success,
    ),
    ValuePropositionItem(
      icon: Icons.group_work_outlined,
      title: AppStrings.buildTogether,
      description:
          'Kolaborasi dalam proyek nyata bersama member lain. Belajar teamwork seperti di dunia kerja.',
      color: AppColors.secondary,
    ),
    ValuePropositionItem(
      icon: Icons.library_books_outlined,
      title: AppStrings.freeCurriculum,
      description:
          'Kurikulum yang telah dikurasi oleh praktisi industri. Dari basic hingga advanced level.',
      color: AppColors.warning,
    ),
    ValuePropositionItem(
      icon: Icons.people_outline,
      title: AppStrings.mentorCommunity,
      description:
          'Mentor berpengalaman dan komunitas yang supportive. Siap membantu 24/7.',
      color: AppColors.primary,
    ),
    ValuePropositionItem(
      icon: Icons.emoji_events_outlined,
      title: AppStrings.dailyChallenges,
      description:
          'Tantangan harian untuk menjaga konsistensi belajar. Raih achievement dan badge keren!',
      color: AppColors.accent,
    ),
  ];
}

class ValuePropositionItem {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  ValuePropositionItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });
}

class ValuePropositionCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const ValuePropositionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  State<ValuePropositionCard> createState() => _ValuePropositionCardState();
}

class _ValuePropositionCardState extends State<ValuePropositionCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _hoverController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _elevationAnimation;

  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeInOut),
    );

    _elevationAnimation = Tween<double>(begin: 4.0, end: 12.0).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _hoverController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: MouseRegion(
            onEnter: (_) {
              setState(() => _isHovered = true);
              _hoverController.forward();
            },
            onExit: (_) {
              setState(() => _isHovered = false);
              _hoverController.reverse();
            },
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _isHovered
                      ? widget.color.withOpacity(0.5)
                      : widget.color.withOpacity(0.2),
                  width: _isHovered ? 2 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withOpacity(0.1),
                    blurRadius: _elevationAnimation.value,
                    offset: Offset(0, _elevationAnimation.value / 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon Container
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: widget.color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: widget.color.withOpacity(0.3)),
                    ),
                    child: Icon(widget.icon, color: widget.color, size: 28),
                  ),

                  const SizedBox(height: 20),

                  // Title
                  Text(
                    widget.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Description
                  Text(
                    widget.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.6,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const Spacer(),

                  // Hover indicator
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: _isHovered ? 40 : 20,
                    height: 3,
                    decoration: BoxDecoration(
                      color: widget.color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
