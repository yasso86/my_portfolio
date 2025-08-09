import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المشاريع'),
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

            // Flutter Projects
            _buildProjectSection(
              context,
              'مشاريع Flutter',
              Icons.phone_android,
              Colors.blue,
              _getFlutterProjects(),
            ),
            const SizedBox(height: 32),

            // Telegram Bots
            _buildProjectSection(
              context,
              'روبوتات Telegram',
              Icons.smart_toy,
              Colors.green,
              _getTelegramProjects(),
            ),
            const SizedBox(height: 32),

            // Web Projects
            _buildProjectSection(
              context,
              'مشاريع الويب',
              Icons.web,
              Colors.orange,
              _getWebProjects(),
            ),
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
          'مشاريعي',
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 8),
        Text(
          'مجموعة من أفضل مشاريعي في تطوير التطبيقات والروبوتات',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ).animate().fadeIn(delay: 400.ms),
      ],
    );
  }

  Widget _buildProjectSection(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    List<ProjectData> projects,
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
        ...projects
            .map((project) => _buildProjectCard(context, project))
            .toList(),
      ],
    );
  }

  Widget _buildProjectCard(BuildContext context, ProjectData project) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: project.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(project.icon, color: project.color, size: 30),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project.title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        project.subtitle,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: project.statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: project.statusColor.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    project.status,
                    style: TextStyle(
                      color: project.statusColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              project.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: project.technologies
                  .map((tech) => _buildTechChip(context, tech))
                  .toList(),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                if (project.githubUrl != null)
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final Uri uri = Uri.parse(project.githubUrl!);
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(
                            uri,
                            mode: LaunchMode.externalApplication,
                          );
                        } else {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('لا يمكن فتح رابط GitHub'),
                              ),
                            );
                          }
                        }
                      },
                      icon: const Icon(Icons.code),
                      label: const Text('عرض الكود'),
                    ),
                  ),
                if (project.githubUrl != null && project.demoUrl != null)
                  const SizedBox(width: 12),
                if (project.demoUrl != null)
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final Uri uri = Uri.parse(project.demoUrl!);
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(
                            uri,
                            mode: LaunchMode.externalApplication,
                          );
                        } else {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('لا يمكن فتح رابط Demo'),
                              ),
                            );
                          }
                        }
                      },
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('عرض Demo'),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.2);
  }

  Widget _buildTechChip(BuildContext context, String tech) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
        ),
      ),
      child: Text(
        tech,
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  List<ProjectData> _getFlutterProjects() {
    return [
      ProjectData(
        title: 'تطبيق إدارة المهام',
        subtitle: 'تطبيق Flutter متعدد المنصات',
        description:
            'تطبيق شامل لإدارة المهام والمشاريع مع ميزات متقدمة مثل المزامنة السحابية والإشعارات الذكية.',
        icon: Icons.task_alt,
        color: Colors.blue,
        status: 'مكتمل',
        statusColor: Colors.green,
        technologies: ['Flutter', 'Dart', 'Firebase', 'Provider'],
        githubUrl: 'https://github.com/example/task-app',
        demoUrl: 'https://example.com/task-app',
      ),
      ProjectData(
        title: 'تطبيق الطقس',
        subtitle: 'تطبيق معلومات الطقس',
        description:
            'تطبيق يعرض معلومات الطقس الحالية والتوقعات المستقبلية مع واجهة مستخدم جميلة.',
        icon: Icons.wb_sunny,
        color: Colors.orange,
        status: 'مكتمل',
        statusColor: Colors.green,
        technologies: ['Flutter', 'Dart', 'HTTP', 'JSON'],
        githubUrl: 'https://github.com/example/weather-app',
        demoUrl: null,
      ),
      ProjectData(
        title: 'تطبيق المطعم',
        subtitle: 'تطبيق طلب الطعام',
        description:
            'تطبيق لطلب الطعام من المطاعم مع نظام دفع إلكتروني وتتبع الطلبات.',
        icon: Icons.restaurant,
        color: Colors.red,
        status: 'قيد التطوير',
        statusColor: Colors.orange,
        technologies: ['Flutter', 'Dart', 'Stripe', 'MongoDB'],
        githubUrl: null,
        demoUrl: null,
      ),
    ];
  }

  List<ProjectData> _getTelegramProjects() {
    return [
      ProjectData(
        title: 'روبوت إدارة المجموعات',
        subtitle: 'روبوت Telegram متقدم',
        description:
            'روبوت ذكي لإدارة المجموعات مع ميزات متقدمة مثل الحماية من الرسائل المزعجة وإدارة الأعضاء.',
        icon: Icons.group,
        color: Colors.green,
        status: 'مكتمل',
        statusColor: Colors.green,
        technologies: ['Python', 'python-telegram-bot', 'PostgreSQL'],
        githubUrl: 'https://github.com/example/group-bot',
        demoUrl: 'https://t.me/group_bot',
      ),
      ProjectData(
        title: 'روبوت الأخبار',
        subtitle: 'روبوت أخبار ذكي',
        description:
            'روبوت يرسل آخر الأخبار والعناوين المهمة للمستخدمين حسب اهتماماتهم.',
        icon: Icons.newspaper,
        color: Colors.blue,
        status: 'مكتمل',
        statusColor: Colors.green,
        technologies: ['Python', 'NewsAPI', 'SQLite'],
        githubUrl: 'https://github.com/example/news-bot',
        demoUrl: 'https://t.me/news_bot',
      ),
      ProjectData(
        title: 'روبوت الترجمة',
        subtitle: 'روبوت ترجمة فوري',
        description:
            'روبوت يقوم بترجمة النصوص بين اللغات المختلفة باستخدام Google Translate API.',
        icon: Icons.translate,
        color: Colors.purple,
        status: 'قيد التطوير',
        statusColor: Colors.orange,
        technologies: ['Python', 'googletrans', 'Redis'],
        githubUrl: null,
        demoUrl: null,
      ),
    ];
  }

  List<ProjectData> _getWebProjects() {
    return [
      ProjectData(
        title: 'موقع المحفظة الشخصية',
        subtitle: 'موقع ويب تفاعلي',
        description:
            'موقع محفظة شخصية مع تصميم حديث ومتجاوب يعرض المشاريع والمهارات.',
        icon: Icons.person,
        color: Colors.indigo,
        status: 'مكتمل',
        statusColor: Colors.green,
        technologies: ['React', 'TypeScript', 'Tailwind CSS'],
        githubUrl: 'https://github.com/example/portfolio',
        demoUrl: 'https://example.com/portfolio',
      ),
      ProjectData(
        title: 'منصة التعلم الإلكتروني',
        subtitle: 'منصة تعليمية شاملة',
        description:
            'منصة تعليمية تقدم دورات فيديو مع نظام إدارة المحتوى والدفع الإلكتروني.',
        icon: Icons.school,
        color: Colors.teal,
        status: 'مكتمل',
        statusColor: Colors.green,
        technologies: ['Next.js', 'Node.js', 'MongoDB', 'Stripe'],
        githubUrl: 'https://github.com/example/e-learning',
        demoUrl: 'https://example.com/e-learning',
      ),
    ];
  }
}

class ProjectData {
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color color;
  final String status;
  final Color statusColor;
  final List<String> technologies;
  final String? githubUrl;
  final String? demoUrl;

  ProjectData({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.color,
    required this.status,
    required this.statusColor,
    required this.technologies,
    this.githubUrl,
    this.demoUrl,
  });
}
