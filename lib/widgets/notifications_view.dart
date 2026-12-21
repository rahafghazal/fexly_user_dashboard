import 'package:fixly_app/theme/adminTheme.dart';
import 'package:flutter/material.dart';

/// إشعار واحد (مشترك بين اليوزر والأدمن والفني).
class AppNotification {
  final String key;
  final String title;
  final String subtitle;
  final String timeLabel;
  final IconData icon;
  final Color color;

  const AppNotification({
    required this.key,
    required this.title,
    required this.subtitle,
    required this.timeLabel,
    required this.icon,
    required this.color,
  });
}

/// نفس فكرة إشعارات الشركة: القائمة بتنحسب من البيانات الحالية،
/// وحالة "مقروء" محفوظة بالمفتاح.
class NotificationCenter extends ChangeNotifier {
  NotificationCenter(this.build);

  final List<AppNotification> Function() build;
  final Set<String> _read = {};

  bool isRead(String key) => _read.contains(key);

  int get unreadCount => build().where((n) => !isRead(n.key)).length;

  void markRead(String key) {
    if (_read.add(key)) notifyListeners();
  }

  void markAll() {
    _read.addAll(build().map((n) => n.key));
    notifyListeners();
  }

  /// بعد ما تتغير البيانات من صفحة ما إلها Store.
  void refresh() => notifyListeners();
}

/// زر mark all وقائمة الإشعارات.
class NotificationList extends StatelessWidget {
  final NotificationCenter center;
  final Listenable? source;

  const NotificationList({super.key, required this.center, this.source});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([center, source]),
      builder: (context, _) {
        final items = center.build();
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: center.unreadCount == 0 ? null : center.markAll,
                child: const Text('mark all'),
              ),
            ),
            if (items.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 60),
                child: Center(
                  child: Text(
                    'No notifications.',
                    style: TextStyle(color: AppThemeConstants.subtitleGrey),
                  ),
                ),
              ),
            for (final n in items) _tile(n),
          ],
        );
      },
    );
  }

  Widget _tile(AppNotification n) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: center.isRead(n.key)
            ? const Color(0xFFF0F3F8)
            : AppThemeConstants.backgroundWhite,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: () => center.markRead(n.key),
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: n.color.withValues(alpha: 0.15),
                  child: Icon(n.icon, size: 22, color: n.color),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              n.title,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: AppThemeConstants.navyBlue,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            n.timeLabel,
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppThemeConstants.subtitleGrey,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        n.subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.35,
                          color: AppThemeConstants.subtitleGrey,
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
    );
  }
}
