import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';

class ProjectsShowcaseSection extends StatelessWidget {
  const ProjectsShowcaseSection({super.key});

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
            AppStrings.communityProjects,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: isDesktop ? 36 : 28,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          Text(
            'Karya nyata yang dihasilkan oleh komunitas Baricode',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 60),

          // Projects Grid
          AnimationLimiter(
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isDesktop ? 2 : 1,
                crossAxisSpacing: 32,
                mainAxisSpacing: 32,
                childAspectRatio: isDesktop ? 1.4 : 1.2,
              ),
              itemCount: _projects.length,
              itemBuilder: (context, index) {
                final project = _projects[index];
                return AnimationConfiguration.staggeredGrid(
                  position: index,
                  duration: const Duration(milliseconds: 600),
                  columnCount: isDesktop ? 2 : 1,
                  child: SlideAnimation(
                    verticalOffset: 30,
                    child: FadeInAnimation(
                      child: ProjectCard(project: project),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 40),

          // View All Projects Button
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.code),
            label: const Text('Lihat Semua Proyek'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            ),
          ),
        ],
      ),
    );
  }

  static final List<ProjectItem> _projects = [
    ProjectItem(
      title: 'Baricode Todo App',
      description:
          'Aplikasi todo list dengan fitur kolaborasi real-time dan sync multi-device.',
      technologies: ['React', 'Node.js', 'Socket.io', 'MongoDB'],
      contributors: 8,
      stars: 45,
      color: AppColors.primary,
      status: 'Active',
    ),
    ProjectItem(
      title: 'Community API',
      description:
          'REST API untuk platform komunitas dengan authentication dan rate limiting.',
      technologies: ['Express.js', 'JWT', 'Redis', 'PostgreSQL'],
      contributors: 12,
      stars: 67,
      color: AppColors.success,
      status: 'Stable',
    ),
    ProjectItem(
      title: 'Discord Bot Helper',
      description:
          'Bot Discord untuk membantu management komunitas dan automated moderation.',
      technologies: ['Discord.js', 'Node.js', 'SQLite'],
      contributors: 6,
      stars: 23,
      color: AppColors.secondary,
      status: 'Beta',
    ),
    ProjectItem(
      title: 'Baricode UI Kit',
      description:
          'Component library dengan design system untuk konsistensi UI/UX.',
      technologies: ['React', 'Storybook', 'Sass', 'Figma'],
      contributors: 15,
      stars: 89,
      color: AppColors.warning,
      status: 'Active',
    ),
  ];
}

class ProjectItem {
  final String title;
  final String description;
  final List<String> technologies;
  final int contributors;
  final int stars;
  final Color color;
  final String status;

  ProjectItem({
    required this.title,
    required this.description,
    required this.technologies,
    required this.contributors,
    required this.stars,
    required this.color,
    required this.status,
  });
}

class ProjectCard extends StatefulWidget {
  final ProjectItem project;

  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..translate(0.0, _isHovered ? -5.0 : 0.0),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: widget.project.color.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: widget.project.color.withOpacity(0.1),
              blurRadius: _isHovered ? 20 : 10,
              offset: Offset(0, _isHovered ? 10 : 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: widget.project.color.withOpacity(0.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.project.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: widget.project.color,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      widget.project.status,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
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
                      widget.project.description,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Technologies
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: widget.project.technologies
                          .map(
                            (tech) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: widget.project.color.withOpacity(0.3),
                                ),
                              ),
                              child: Text(
                                tech,
                                style: TextStyle(
                                  color: widget.project.color,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    const Spacer(),

                    // Stats
                    Row(
                      children: [
                        Icon(
                          Icons.people,
                          color: AppColors.textMuted,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${widget.project.contributors}',
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Icon(Icons.star, color: AppColors.warning, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          '${widget.project.stars}',
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 14,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.open_in_new,
                            color: widget.project.color,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
