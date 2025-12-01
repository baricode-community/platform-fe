import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';

class RoadmapSection extends StatelessWidget {
  const RoadmapSection({super.key});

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
            AppStrings.roadmap,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: isDesktop ? 36 : 28,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          Text(
            'Perjalanan pengembangan platform Baricode ke depannya',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 60),

          // Roadmap Timeline
          AnimationLimiter(
            child: Column(
              children: AnimationConfiguration.toStaggeredList(
                duration: const Duration(milliseconds: 600),
                childAnimationBuilder: (widget) => SlideAnimation(
                  horizontalOffset: 50.0,
                  child: FadeInAnimation(child: widget),
                ),
                children: _roadmapItems.asMap().entries.map((entry) {
                  int index = entry.key;
                  RoadmapItem item = entry.value;
                  bool isLast = index == _roadmapItems.length - 1;

                  return RoadmapItemWidget(
                    item: item,
                    isLast: isLast,
                    isDesktop: isDesktop,
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static final List<RoadmapItem> _roadmapItems = [
    RoadmapItem(
      title: AppStrings.basicPlatform,
      description:
          'Platform dasar dengan fitur forum, profil member, dan sistem auth',
      status: RoadmapStatus.completed,
      date: 'Q1 2024',
      features: ['User registration', 'Forum discussion', 'Profile management'],
    ),
    RoadmapItem(
      title: AppStrings.codingChallenges,
      description: 'Sistem challenge harian dan weekly dengan leaderboard',
      status: RoadmapStatus.completed,
      date: 'Q2 2024',
      features: ['Daily challenges', 'Leaderboard', 'Progress tracking'],
    ),
    RoadmapItem(
      title: AppStrings.monthlyHack,
      description: 'Platform hackathon bulanan dengan sistem tim dan judging',
      status: RoadmapStatus.inProgress,
      date: 'Q3 2024',
      features: ['Team formation', 'Project submission', 'Voting system'],
    ),
    RoadmapItem(
      title: AppStrings.badgeSystem,
      description: 'Gamification dengan achievement, badge, dan XP system',
      status: RoadmapStatus.planned,
      date: 'Q4 2024',
      features: ['Achievement badges', 'XP system', 'User levels'],
    ),
    RoadmapItem(
      title: AppStrings.mobileApp,
      description: 'Aplikasi mobile untuk iOS dan Android',
      status: RoadmapStatus.planned,
      date: 'Q1 2025',
      features: ['Native mobile app', 'Push notifications', 'Offline mode'],
    ),
  ];
}

enum RoadmapStatus { completed, inProgress, planned }

class RoadmapItem {
  final String title;
  final String description;
  final RoadmapStatus status;
  final String date;
  final List<String> features;

  RoadmapItem({
    required this.title,
    required this.description,
    required this.status,
    required this.date,
    required this.features,
  });
}

class RoadmapItemWidget extends StatefulWidget {
  final RoadmapItem item;
  final bool isLast;
  final bool isDesktop;

  const RoadmapItemWidget({
    super.key,
    required this.item,
    required this.isLast,
    required this.isDesktop,
  });

  @override
  State<RoadmapItemWidget> createState() => _RoadmapItemWidgetState();
}

class _RoadmapItemWidgetState extends State<RoadmapItemWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color get _statusColor {
    switch (widget.item.status) {
      case RoadmapStatus.completed:
        return AppColors.success;
      case RoadmapStatus.inProgress:
        return AppColors.warning;
      case RoadmapStatus.planned:
        return AppColors.info;
    }
  }

  IconData get _statusIcon {
    switch (widget.item.status) {
      case RoadmapStatus.completed:
        return Icons.check_circle;
      case RoadmapStatus.inProgress:
        return Icons.schedule;
      case RoadmapStatus.planned:
        return Icons.schedule;
    }
  }

  String get _statusText {
    switch (widget.item.status) {
      case RoadmapStatus.completed:
        return 'Selesai';
      case RoadmapStatus.inProgress:
        return 'Dalam Proses';
      case RoadmapStatus.planned:
        return 'Direncanakan';
    }
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline line and indicator
          Column(
            children: [
              // Status indicator
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _statusColor, width: 2),
                ),
                child: Icon(_statusIcon, color: _statusColor, size: 20),
              ),

              // Timeline line
              if (!widget.isLast)
                Container(
                  width: 2,
                  height: 60,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        _statusColor.withOpacity(0.5),
                        AppColors.textMuted.withOpacity(0.3),
                      ],
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(width: 24),

          // Content
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
                if (_isExpanded) {
                  _controller.forward();
                } else {
                  _controller.reverse();
                }
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _statusColor.withOpacity(0.3)),
                  boxShadow: [
                    BoxShadow(
                      color: _statusColor.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.item.title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _statusColor.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    child: Text(
                                      _statusText,
                                      style: TextStyle(
                                        color: _statusColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    widget.item.date,
                                    style: const TextStyle(
                                      color: AppColors.textMuted,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          _isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Description
                    Text(
                      widget.item.description,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),

                    // Expandable features
                    AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: _isExpanded
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 16),
                                const Text(
                                  'Features:',
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                ...widget.item.features
                                    .map(
                                      (feature) => Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 4,
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.check_circle_outline,
                                              color: _statusColor,
                                              size: 16,
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                feature,
                                                style: const TextStyle(
                                                  color:
                                                      AppColors.textSecondary,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ],
                            )
                          : const SizedBox.shrink(),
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
}
