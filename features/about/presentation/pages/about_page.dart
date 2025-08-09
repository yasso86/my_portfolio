import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/constants/app_constants.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('عني'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            _buildHeroSection(context),
            const SizedBox(height: 32),

            // About Me
            _buildAboutSection(context),
            const SizedBox(height: 32),

            // Experience
            _buildExperienceSection(context),
            const SizedBox(height: 32),

            // Education
            _buildEducationSection(context),
            const SizedBox(height: 32),

            // Services
            _buildServicesSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 4,
              ),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 71,
              backgroundColor: Theme.of(
                context,
              ).colorScheme.primary.withOpacity(0.1),
              child: Icon(
                Icons.person,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ).animate().scale(duration: 800.ms),

          const SizedBox(height: 24),

          Text(
            AppConstants.developerName,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ).animate().fadeIn(delay: 200.ms),

          const SizedBox(height: 8),

          Text(
            AppConstants.developerTitle,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Theme.of(context).colorScheme.secondary,
            ),
          ).animate().fadeIn(delay: 400.ms),

          const SizedBox(height: 16),

          Text(
            AppConstants.developerSubtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 600.ms),
        ],
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'نبذة عني',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildInfoRow(
                  context,
                  Icons.person,
                  'الاسم',
                  AppConstants.developerName,
                ),
                const SizedBox(height: 16),
                _buildInfoRow(
                  context,
                  Icons.work,
                  'المهنة',
                  AppConstants.developerTitle,
                ),
                const SizedBox(height: 16),
                _buildInfoRow(
                  context,
                  Icons.location_on,
                  'الموقع',
                  "جمهوريه مصر العربيه",
                ),
                const SizedBox(height: 16),
                _buildInfoRow(
                  context,
                  Icons.email,
                  'البريد الإلكتروني',
                  AppConstants.email,
                ),
                const SizedBox(height: 16),
                _buildInfoRow(
                  context,
                  Icons.phone,
                  'الهاتف',
                  AppConstants.phone,
                ),
              ],
            ),
          ),
        ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.2),
      ],
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.7),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExperienceSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الخبرات',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 16),
        _buildExperienceCard(
          context,
          'مطور تطبيقات Flutter',
          'مشاريع مستقلة',
          '2022 - الحالي',
          'تطوير تطبيقات متعددة المنصات باستخدام Flutter و Dart',
          Icons.phone_android,
          Colors.blue,
        ),
        const SizedBox(height: 16),
        _buildExperienceCard(
          context,
          'مطور روبوتات Telegram',
          'مشاريع مستقلة',
          '2021 - الحالي',
          'تطوير روبوتات ذكية للخدمات المختلفة باستخدام Python',
          Icons.smart_toy,
          Colors.green,
        ),
        const SizedBox(height: 16),
        _buildExperienceCard(
          context,
          'مطور ويب',
          'شركة الحلول الرقمية',
          '2020 - 2022',
          'تطوير مواقع ويب تفاعلية باستخدام Flutter و Dart',
          Icons.web,
          Colors.orange,
        ),
      ],
    );
  }

  Widget _buildExperienceCard(
    BuildContext context,
    String title,
    String company,
    String period,
    String description,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    company,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.secondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    period,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.2);
  }

  Widget _buildEducationSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'التعليم',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildEducationItem(
                  context,
                  'بكالوريوس علوم الحاسب',
                  'جامعة الملك فهد للبترول والمعادن',
                  '2016 - 2020',
                  Icons.school,
                  Colors.purple,
                ),
                const SizedBox(height: 16),
                _buildEducationItem(
                  context,
                  'دورة Flutter المتقدمة',
                  'Udemy',
                  '2022',
                  Icons.phone_android,
                  Colors.blue,
                ),
                const SizedBox(height: 16),
                _buildEducationItem(
                  context,
                  'دورة Python للروبوتات',
                  'Coursera',
                  '2021',
                  Icons.smart_toy,
                  Colors.green,
                ),
              ],
            ),
          ),
        ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.2),
      ],
    );
  }

  Widget _buildEducationItem(
    BuildContext context,
    String degree,
    String institution,
    String year,
    IconData icon,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                degree,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                institution,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                year,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildServicesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الخدمات المقدمة',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
          children: [
            _buildServiceCard(
              context,
              'تطوير تطبيقات Flutter',
              'تطبيقات متعددة المنصات',
              Icons.phone_android,
              Colors.blue,
            ),
            _buildServiceCard(
              context,
              'روبوتات Telegram',
              'روبوتات ذكية للخدمات',
              Icons.smart_toy,
              Colors.green,
            ),
            _buildServiceCard(
              context,
              'تطوير المواقع',
              'مواقع تفاعلية حديثة',
              Icons.web,
              Colors.orange,
            ),
            _buildServiceCard(
              context,
              'استشارات تقنية',
              'نصائح وحلول تقنية',
              Icons.support_agent,
              Colors.purple,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 400.ms).scale();
  }
}
