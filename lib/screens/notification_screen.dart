import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Dummy notification data
  final List<Map<String, dynamic>> _notifications = [
    {
      'id': 1,
      'title': 'New Consultation Request',
      'message': 'You have a new consultation request from Mr. Raj Sharma',
      'timestamp': '10:30 AM',
      'isRead': false,
      'type': 'request',
    },
    {
      'id': 2,
      'title': 'Consultation Reminder',
      'message': 'You have a consultation with Dr. Priya Mehta in 1 hour',
      'timestamp': '9:15 AM',
      'isRead': true,
      'type': 'reminder',
    },
    {
      'id': 3,
      'title': 'Consultation Completed',
      'message': 'Your consultation with Ms. Anjali Patel has been completed',
      'timestamp': 'Yesterday',
      'isRead': true,
      'type': 'completed',
    },
    {
      'id': 4,
      'title': 'Rating Received',
      'message': 'You received a 5-star rating from Mr. Amit Singh',
      'timestamp': 'Yesterday',
      'isRead': false,
      'type': 'rating',
    },
    {
      'id': 5,
      'title': 'System Update',
      'message': 'The application has been updated to version 1.2.0',
      'timestamp': '2 days ago',
      'isRead': true,
      'type': 'system',
    },
  ];

  // Function to get icon based on notification type
  Icon _getNotificationIcon(String type) {
    switch (type) {
      case 'request':
        return const Icon(Icons.pending_actions, color: Color(0xFF4285F4), size: 28);
      case 'reminder':
        return const Icon(Icons.notifications_active, color: Colors.orange, size: 28);
      case 'completed':
        return const Icon(Icons.check_circle, color: Colors.green, size: 28);
      case 'rating':
        return const Icon(Icons.star, color: Colors.yellow, size: 28);
      case 'system':
        return const Icon(Icons.info, color: Colors.grey, size: 28);
      default:
        return const Icon(Icons.notifications, color: Color(0xFF4285F4), size: 28);
    }
  }

  // Function to mark notification as read
  void _markAsRead(int id) {
    setState(() {
      final index = _notifications.indexWhere((notification) => notification['id'] == id);
      if (index != -1) {
        _notifications[index]['isRead'] = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              title: const Text(
                'Notifications',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    // Mark all as read functionality
                    setState(() {
                      for (var notification in _notifications) {
                        notification['isRead'] = true;
                      }
                    });
                  },
                  child: const Text(
                    'Mark all as read',
                    style: TextStyle(
                      color: Color(0xFF4285F4),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _notifications.length,
                itemBuilder: (context, index) {
                  final notification = _notifications[index];
                  return GestureDetector(
                    onTap: () {
                      _markAsRead(notification['id']);
                      // Navigate to appropriate screen based on notification type
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: notification['isRead'] ? Colors.white : const Color(0xFFE8F0FE),
                        border: Border(
                          bottom: BorderSide(color: Colors.grey[200]!, width: 1),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Notification Icon
                          Container(
                            margin: const EdgeInsets.only(right: 12, top: 4),
                            child: _getNotificationIcon(notification['type']),
                          ),
                          // Notification Content
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  notification['title'],
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  notification['message'],
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[700],
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  notification['timestamp'],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Unread Indicator
                          if (!notification['isRead'])
                            Container(
                              margin: const EdgeInsets.only(left: 8, top: 4),
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Color(0xFF4285F4),
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}