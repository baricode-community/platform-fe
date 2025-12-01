import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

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
            AppStrings.testimonials,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: isDesktop ? 36 : 28,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          Text(
            'Apa kata member komunitas tentang Baricode',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 60),

          // Testimonials Grid
          AnimationLimiter(
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isDesktop ? 3 : (isTablet ? 2 : 1),
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: isDesktop ? 0.8 : (isTablet ? 0.9 : 1.0),
              ),
              itemCount: _testimonials.length,
              itemBuilder: (context, index) {
                final testimonial = _testimonials[index];
                return AnimationConfiguration.staggeredGrid(
                  position: index,
                  duration: const Duration(milliseconds: 600),
                  columnCount: isDesktop ? 3 : (isTablet ? 2 : 1),
                  child: ScaleAnimation(
                    child: FadeInAnimation(
                      child: TestimonialCard(testimonial: testimonial),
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

  static final List<TestimonialItem> _testimonials = [
    TestimonialItem(
      name: 'Andi Pratama',
      role: 'Frontend Developer',
      avatar: '👨‍💻',
      message:
          'Di Baricode saya belajar konsisten dan dapat mentor yang baik. Dari yang gak tau apa-apa, sekarang udah kerja sebagai Frontend Developer!',
      rating: 5,
      joinDate: '6 bulan yang lalu',
    ),
    TestimonialItem(
      name: 'Sari Dewi',
      role: 'Fullstack Developer',
      avatar: '👩‍💻',
      message:
          'Komunitas yang sangat supportive! Pas stuck di project, selalu ada yang bantuin. Sekarang malah jadi mentor juga di sini.',
      rating: 5,
      joinDate: '1 tahun yang lalu',
    ),
    TestimonialItem(
      name: 'Budi Santoso',
      role: 'Backend Developer',
      avatar: '🧑‍💻',
      message:
          'Challenge 30 hari ngoding di Baricode bikin coding habit jadi kuat banget. Sekarang ngoding jadi daily routine!',
      rating: 5,
      joinDate: '8 bulan yang lalu',
    ),
    TestimonialItem(
      name: 'Lisa Chen',
      role: 'UI/UX Designer',
      avatar: '👩‍🎨',
      message:
          'Walaupun background design, tapi di Baricode bisa belajar coding juga. Sekarang jadi lebih paham frontend development.',
      rating: 5,
      joinDate: '4 bulan yang lalu',
    ),
    TestimonialItem(
      name: 'Raka Putra',
      role: 'Mobile Developer',
      avatar: '👨‍🔬',
      message:
          'Hackathon bulanan di Baricode seru banget! Ketemu banyak teman dan dapet pengalaman kerja dalam tim.',
      rating: 5,
      joinDate: '10 bulan yang lalu',
    ),
    TestimonialItem(
      name: 'Nina Sari',
      role: 'DevOps Engineer',
      avatar: '👩‍🔧',
      message:
          'Dari student biasa sampai bisa deploy production. Thanks Baricode untuk journey yang amazing!',
      rating: 5,
      joinDate: '1.5 tahun yang lalu',
    ),
  ];
}

class TestimonialItem {
  final String name;
  final String role;
  final String avatar;
  final String message;
  final int rating;
  final String joinDate;

  TestimonialItem({
    required this.name,
    required this.role,
    required this.avatar,
    required this.message,
    required this.rating,
    required this.joinDate,
  });
}

class TestimonialCard extends StatefulWidget {
  final TestimonialItem testimonial;

  const TestimonialCard({super.key, required this.testimonial});

  @override
  State<TestimonialCard> createState() => _TestimonialCardState();
}

class _TestimonialCardState extends State<TestimonialCard>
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
          border: Border.all(
            color: AppColors.primary.withOpacity(_isHovered ? 0.4 : 0.2),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.1),
              blurRadius: _isHovered ? 20 : 10,
              offset: Offset(0, _isHovered ? 10 : 5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with avatar and rating
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                      child: Text(
                        widget.testimonial.avatar,
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.testimonial.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          widget.testimonial.role,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Rating stars
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    Icons.star,
                    color: index < widget.testimonial.rating
                        ? AppColors.warning
                        : AppColors.textMuted,
                    size: 16,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Quote
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primary.withOpacity(0.2)),
                ),
                child: Text(
                  '"${widget.testimonial.message}"',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    height: 1.5,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),

              const Spacer(),

              // Join date
              Text(
                'Bergabung ${widget.testimonial.joinDate}',
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
