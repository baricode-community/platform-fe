import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../../shared/widgets/animated_widgets.dart';
import '../widgets/hero_section.dart';
import '../widgets/value_proposition_section.dart';
import '../widgets/features_showcase_section.dart';
import '../widgets/meme_hall_section.dart';
import '../widgets/programs_section.dart';
import '../widgets/projects_showcase_section.dart';
import '../widgets/testimonials_section.dart';
import '../widgets/roadmap_section.dart';
import '../widgets/join_section.dart';
import '../widgets/footer_section.dart';
import '../widgets/app_bar_widget.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // App Bar
            const SliverAppBarWidget(),

            // Main content
            SliverToBoxAdapter(
              child: AnimationLimiter(
                child: Column(
                  children: AnimationConfiguration.toStaggeredList(
                    duration: const Duration(milliseconds: 600),
                    childAnimationBuilder: (widget) => SlideAnimation(
                      horizontalOffset: 50.0,
                      child: FadeInAnimation(child: widget),
                    ),
                    children: const [
                      // 1. Hero Section
                      HeroSection(),

                      // 2. Value Proposition
                      ValuePropositionSection(),

                      // 3. Features Showcase
                      FeaturesShowcaseSection(),

                      // 4. Meme Hall
                      MemeHallSection(),

                      // 5. Programs Section
                      ProgramsSection(),

                      // 6. Projects Showcase
                      ProjectsShowcaseSection(),

                      // 7. Testimonials
                      TestimonialsSection(),

                      // 8. Roadmap
                      RoadmapSection(),

                      // 9. Join Section
                      JoinSection(),

                      // 10. Footer
                      FooterSection(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
