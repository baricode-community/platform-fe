import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 1024;
    final isTablet = size.width > 768;

    return Container(
      width: double.infinity,
      color: AppColors.cardBackground,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : (isTablet ? 40 : 24),
        vertical: 60,
      ),
      child: Column(
        children: [
          if (isDesktop) _buildDesktopFooter() else _buildMobileFooter(),

          const SizedBox(height: 40),

          // Divider
          Container(
            width: double.infinity,
            height: 1,
            color: AppColors.textMuted.withOpacity(0.3),
          ),

          const SizedBox(height: 24),

          // Bottom section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  AppStrings.copyright,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 14,
                  ),
                ),
              ),
              if (isDesktop) ...[
                const SizedBox(width: 20),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Privacy Policy',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Terms of Service',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopFooter() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Brand section
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo and tagline
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: AppColors.primaryGradient,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'B',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    AppStrings.appName,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Text(
                AppStrings.tagline,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 24),

              // Social media
              Row(
                children: [
                  _buildSocialButton(Icons.discord, 'Discord', () {}),
                  const SizedBox(width: 12),
                  _buildSocialButton(Icons.telegram, 'Telegram', () {}),
                  const SizedBox(width: 12),
                  _buildSocialButton(Icons.code, 'GitHub', () {}),
                  const SizedBox(width: 12),
                  _buildSocialButton(Icons.language, 'Website', () {}),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(width: 60),

        // Links section
        Expanded(
          flex: 2,
          child: Row(
            children: [
              Expanded(
                child: _buildLinkColumn('Platform', [
                  'Fitur',
                  'Program',
                  'Hackathon',
                  'Playground',
                  'Roadmap',
                ]),
              ),
              Expanded(
                child: _buildLinkColumn('Komunitas', [
                  'Forum',
                  'Discord',
                  'Telegram',
                  'Events',
                  'Mentoring',
                ]),
              ),
              Expanded(
                child: _buildLinkColumn('Resources', [
                  'Documentation',
                  'API Reference',
                  'Tutorials',
                  'Blog',
                  'Help Center',
                ]),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileFooter() {
    return Column(
      children: [
        // Brand section
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: AppColors.primaryGradient,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'B',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  AppStrings.appName,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Text(
              AppStrings.tagline,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            // Social media
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialButton(Icons.discord, 'Discord', () {}),
                const SizedBox(width: 12),
                _buildSocialButton(Icons.telegram, 'Telegram', () {}),
                const SizedBox(width: 12),
                _buildSocialButton(Icons.code, 'GitHub', () {}),
                const SizedBox(width: 12),
                _buildSocialButton(Icons.language, 'Website', () {}),
              ],
            ),
          ],
        ),

        const SizedBox(height: 40),

        // Quick links
        Wrap(
          spacing: 20,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children:
              [
                    'Fitur',
                    'Program',
                    'Komunitas',
                    'Forum',
                    'Documentation',
                    'Help',
                  ]
                  .map(
                    (link) => TextButton(
                      onPressed: () {},
                      child: Text(
                        link,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  )
                  .toList(),
        ),
      ],
    );
  }

  Widget _buildLinkColumn(String title, List<String> links) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        ...links
            .map(
              (link) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () {},
                  child: Text(
                    link,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ],
    );
  }

  Widget _buildSocialButton(IconData icon, String tooltip, VoidCallback onTap) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
      ),
    );
  }
}
