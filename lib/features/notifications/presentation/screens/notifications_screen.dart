import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.calendar_today,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Calendar.io',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
          ],
        ),
        leadingWidth: 160,
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey[300]!, width: 2),
            ),
            child: Stack(
              children: [
                const CircleAvatar(radius: 16, backgroundColor: Colors.grey),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: Row(
                children: [
                  Text(
                    'Notifications',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'MARK ALL AS READ',
                      style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'UPCOMING',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 8),
            _NotificationItem(
              icon: Icons.alarm,
              iconColor: primaryColor,
              backgroundColor: primaryColor.withValues(alpha: 0.1),
              title: 'Reminder: Design UX flow starts in 15 mins',
              time: 'Now',
              actionTag: 'JOIN',
              actionColor: primaryColor,
              showAction: true,
            ),
            _NotificationItem(
              icon: Icons.check_circle,
              iconColor: const Color(0xFF4CAF50),
              backgroundColor: const Color(0xFF4CAF50).withValues(alpha: 0.1),
              title: 'Task completed: Brainstorm with team',
              time: '10m ago',
              actionTag: 'NOW',
              actionColor: const Color(0xFF4CAF50),
              showAction: true,
            ),
            _NotificationItem(
              icon: Icons.folder,
              iconColor: const Color(0xFF2196F3),
              backgroundColor: const Color(0xFF2196F3).withValues(alpha: 0.1),
              title: 'New file shared: Project requirements.docx',
              time: '30m ago',
              actionTag: 'VIEW',
              actionColor: const Color(0xFF2196F3),
              showAction: true,
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'EARLIER',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 8),
            _NotificationItem(
              icon: Icons.groups,
              iconColor: Colors.grey[600]!,
              backgroundColor: Colors.grey[200]!,
              title: 'Daily Standup',
              time: '2h ago',
              showAction: false,
            ),
            _NotificationItem(
              icon: Icons.mail,
              iconColor: Colors.grey[600]!,
              backgroundColor: Colors.grey[200]!,
              title: 'New invite: Q3 Planning',
              time: 'Yesterday',
              showAction: false,
            ),
            _NotificationItem(
              icon: Icons.update,
              iconColor: Colors.grey[600]!,
              backgroundColor: Colors.grey[200]!,
              title: 'Weekly Sync rescheduled',
              time: '2 days ago',
              showAction: false,
            ),
            _NotificationItem(
              icon: Icons.person_add,
              iconColor: Colors.grey[600]!,
              backgroundColor: Colors.grey[200]!,
              title: 'New member added: Sarah Johnson',
              time: '3 days ago',
              showAction: false,
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _BottomNavBar(currentIndex: 3),
    );
  }
}

class _NotificationItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final String title;
  final String time;
  final String? actionTag;
  final Color? actionColor;
  final bool showAction;

  const _NotificationItem({
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.title,
    required this.time,
    this.actionTag,
    this.actionColor,
    this.showAction = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          if (showAction && actionTag != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: actionColor?.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: actionColor ?? Colors.grey),
              ),
              child: Text(
                actionTag!,
                style: TextStyle(
                  color: actionColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const _BottomNavBar({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.calendar_today,
                label: 'Calendar',
                isActive: currentIndex == 0,
                onTap: () {},
                activeColor: primaryColor,
              ),
              _NavItem(
                icon: Icons.task_alt,
                label: 'Tasks',
                isActive: currentIndex == 1,
                onTap: () {},
                activeColor: primaryColor,
              ),
              const SizedBox(width: 48),
              _NavItem(
                icon: Icons.notifications,
                label: 'Alerts',
                isActive: currentIndex == 3,
                onTap: () {},
                activeColor: primaryColor,
              ),
              _NavItem(
                icon: Icons.person,
                label: 'Profile',
                isActive: currentIndex == 4,
                onTap: () {},
                activeColor: primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final Color activeColor;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    required this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isActive ? activeColor : Colors.grey, size: 24),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isActive ? activeColor : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
