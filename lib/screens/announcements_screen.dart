import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final announcements = [
      _AnnouncementData(
        title: 'Summer Collection Drop',
        description:
            'Our new summer collection is now available. Explore 30+ new pieces inspired by coastal Mediterranean living.',
        badge: 'NEW',
        timeAgo: '2 hours ago',
        icon: Icons.wb_sunny_outlined,
      ),
      _AnnouncementData(
        title: 'Free Shipping Weekend',
        description:
            'Enjoy complimentary shipping on all orders this weekend. No minimum purchase required.',
        badge: 'PROMO',
        timeAgo: '1 day ago',
        icon: Icons.local_shipping_outlined,
      ),
      _AnnouncementData(
        title: 'Exclusive Member Sale',
        description:
            'Members get early access to our private sale. Up to 40% off selected pieces from the archive.',
        badge: 'SALE',
        timeAgo: '3 days ago',
        icon: Icons.loyalty_outlined,
      ),
      _AnnouncementData(
        title: 'Atelier Workshop Event',
        description:
            'Join us for an exclusive behind-the-scenes workshop at our Colombo atelier. Limited spots available.',
        timeAgo: '1 week ago',
        icon: Icons.event_outlined,
      ),
      _AnnouncementData(
        title: 'New Store Opening',
        description:
            'We are excited to announce our new flagship store at One Galle Face, Colombo. Grand opening this month.',
        timeAgo: '2 weeks ago',
        icon: Icons.store_outlined,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'ANNOUNCEMENTS',
          style: theme.textTheme.labelLarge?.copyWith(letterSpacing: 2),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Latest Updates', style: theme.textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Stay informed about exclusive events and offers',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            ...announcements.map(
              (a) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.cardWhite,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.backgroundMedium,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          a.icon,
                          color: AppColors.primaryDark,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    a.title,
                                    style: theme.textTheme.labelLarge,
                                  ),
                                ),
                                if (a.badge != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.accentCream,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      a.badge!,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            fontSize: 9,
                                            color: AppColors.primaryDark,
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              a.description,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              a.timeAgo,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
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

class _AnnouncementData {
  final String title;
  final String description;
  final String? badge;
  final String timeAgo;
  final IconData icon;

  _AnnouncementData({
    required this.title,
    required this.description,
    this.badge,
    required this.timeAgo,
    required this.icon,
  });
}
