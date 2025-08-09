import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/constants/app_constants.dart';

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المهارات'),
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
            // Header
            _buildHeader(context),
            const SizedBox(height: 32),

            // Programming Languages
            _buildSkillsSection(
              context,
              'لغات البرمجة',
              Icons.code,
              Colors.blue,
              AppConstants.programmingLanguages,
              [90, 85, 80, 75, 70, 65],
            ),
            const SizedBox(height: 32),

            // Frameworks
            _buildSkillsSection(
              context,
              'أطر العمل',
              Icons.build,
              Colors.green,
              AppConstants.frameworks,
              [95, 80, 85, 90, 75, 80],
            ),
            const SizedBox(height: 32),

            // Databases
            _buildSkillsSection(
              context,
              'قواعد البيانات',
              Icons.storage,
              Colors.orange,
              AppConstants.databases,
              [85, 80, 75, 90, 85],
            ),
            const SizedBox(height: 32),

            // Tools
            _buildSkillsSection(
              context,
              'الأدوات',
              Icons.handyman,
              Colors.purple,
              AppConstants.tools,
              [90, 85, 95, 80, 85, 75],
            ),
            const SizedBox(height: 32),

            // Specializations
            _buildSpecializationsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'مهاراتي التقنية',
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 8),
        Text(
          'مجموعة شاملة من المهارات التقنية التي اكتسبتها عبر سنوات من الخبرة',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ).animate().fadeIn(delay: 400.ms),
      ],
    );
  }

  Widget _buildSkillsSection(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    List<String> skills,
    List<int> percentages,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 12),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: List.generate(
                skills.length,
                (index) => _buildSkillItem(
                  context,
                  skills[index],
                  percentages[index],
                  color,
                  index,
                ),
              ),
            ),
          ),
        ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.2),
      ],
    );
  }

  Widget _buildSkillItem(
    BuildContext context,
    String skill,
    int percentage,
    Color color,
    int index,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                skill,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                '$percentage%',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
                value: percentage / 100,
                backgroundColor: color.withOpacity(0.2),
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              )
              .animate(delay: Duration(milliseconds: 600 + (index * 100)))
              .slideX(begin: -0.5)
              .then()
              .animate()
              .shimmer(duration: 1000.ms, delay: 200.ms),
        ],
      ),
    );
  }

  Widget _buildSpecializationsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'التخصصات',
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
          childAspectRatio: 1.3,
          children: [
            _buildSpecializationCard(
              context,
              'تطوير تطبيقات Flutter',
              'تطبيقات متعددة المنصات',
              Icons.phone_android,
              Colors.blue,
              [
                'تطوير تطبيقات iOS و Android',
                'إدارة الحالة (Provider, Bloc)',
                'التكامل مع APIs',
                'نشر التطبيقات',
              ],
            ),
            _buildSpecializationCard(
              context,
              'روبوتات Telegram',
              'روبوتات ذكية',
              Icons.smart_toy,
              Colors.green,
              [
                'روبوتات إدارة المجموعات',
                'روبوتات الخدمات',
                'التكامل مع APIs',
                'استضافة على السحابة',
              ],
            ),
            _buildSpecializationCard(
              context,
              'تطوير الويب',
              'مواقع تفاعلية',
              Icons.web,
              Colors.orange,
              [
                'تطوير Frontend',
                'تطوير Backend',
                'قواعد البيانات',
                'استضافة المواقع',
              ],
            ),
            _buildSpecializationCard(
              context,
              'DevOps',
              'إدارة البنية التحتية',
              Icons.cloud,
              Colors.purple,
              [
                'إدارة الخوادم',
                'Docker و Kubernetes',
                'CI/CD Pipelines',
                'مراقبة الأداء',
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSpecializationCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    List<String> features,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...features
                .map(
                  (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, size: 16, color: color),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            feature,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 400.ms).scale();
  }
}
