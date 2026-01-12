import 'package:flutter/material.dart';
import 'package:freshcery/const/ThemeColor.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  bool _orderNotifications = true;
  bool _promotionNotifications = true;
  bool _stockNotifications = false;
  bool _emailNotifications = true;
  bool _pushNotifications = true;

  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'Order Shipped',
      'message': 'Your order #FR12345 has been shipped',
      'time': '2 hours ago',
      'read': false,
      'type': 'order',
    },
    {
      'title': 'Special Offer',
      'message': 'Get 20% off on all organic products this week!',
      'time': '5 hours ago',
      'read': false,
      'type': 'promotion',
    },
    {
      'title': 'Order Delivered',
      'message': 'Your order #FR12342 has been delivered',
      'time': '1 day ago',
      'read': true,
      'type': 'order',
    },
    {
      'title': 'Price Drop Alert',
      'message': 'Fresh salmon is now 15% cheaper!',
      'time': '2 days ago',
      'read': true,
      'type': 'promotion',
    },
    {
      'title': 'Back in Stock',
      'message': 'Organic avocados are back in stock',
      'time': '3 days ago',
      'read': true,
      'type': 'stock',
    },
  ];

  Color _getNotificationColor(String type) {
    switch (type) {
      case 'order':
        return Colors.blue;
      case 'promotion':
        return Colors.orange;
      case 'stock':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'order':
        return Icons.local_shipping;
      case 'promotion':
        return Icons.local_offer;
      case 'stock':
        return Icons.inventory;
      default:
        return Icons.notifications;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isSmallScreen = MediaQuery.of(context).size.width < 600;
    final double horizontalPadding = isSmallScreen ? 16.0 : 24.0;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Notifications'),
          backgroundColor: FreshceryColors.primary,
          foregroundColor: Colors.white,
          bottom: TabBar(
            tabs: [
              Tab(
                child: Text(
                  'All Notifications',
                  style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
                ),
              ),
              Tab(
                child: Text(
                  'Settings',
                  style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
                ),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Notifications List
            notifications.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.notifications_none,
                          size: isSmallScreen ? 48 : 64,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No notifications yet',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 16 : 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'We\'ll notify you when something arrives',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: isSmallScreen ? 14 : 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: 16,
                    ),
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {
                      final notification = notifications[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        color: notification['read']
                            ? null
                            : Colors.blue.shade50,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: _getNotificationColor(
                              notification['type'],
                            ).withOpacity(0.1),
                            radius: isSmallScreen ? 20 : 24,
                            child: Icon(
                              _getNotificationIcon(notification['type']),
                              color: _getNotificationColor(
                                notification['type'],
                              ),
                              size: isSmallScreen ? 18 : 22,
                            ),
                          ),
                          title: Text(
                            notification['title'],
                            style: TextStyle(
                              fontWeight: notification['read']
                                  ? FontWeight.normal
                                  : FontWeight.bold,
                              fontSize: isSmallScreen ? 14 : 16,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notification['message'],
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 13 : 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                notification['time'],
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 11 : 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                          trailing: notification['read']
                              ? null
                              : CircleAvatar(
                                  radius: isSmallScreen ? 3 : 4,
                                  backgroundColor: Colors.blue,
                                ),
                          onTap: () {
                            setState(() {
                              notifications[index]['read'] = true;
                            });
                          },
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: isSmallScreen ? 12 : 16,
                            vertical: isSmallScreen ? 8 : 12,
                          ),
                        ),
                      );
                    },
                  ),

            // Notification Settings
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Notification Preferences',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 16 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: Text(
                      'Order Updates',
                      style: TextStyle(fontSize: isSmallScreen ? 15 : 16),
                    ),
                    subtitle: Text(
                      'Get notified about your order status',
                      style: TextStyle(fontSize: isSmallScreen ? 13 : 14),
                    ),
                    value: _orderNotifications,
                    onChanged: (value) {
                      setState(() {
                        _orderNotifications = value;
                      });
                    },
                    contentPadding: EdgeInsets.only(
                      left: isSmallScreen ? 0 : 16,
                      right: isSmallScreen ? 0 : 16,
                    ),
                  ),
                  SwitchListTile(
                    title: Text(
                      'Promotions & Offers',
                      style: TextStyle(fontSize: isSmallScreen ? 15 : 16),
                    ),
                    subtitle: Text(
                      'Receive special offers and discounts',
                      style: TextStyle(fontSize: isSmallScreen ? 13 : 14),
                    ),
                    value: _promotionNotifications,
                    onChanged: (value) {
                      setState(() {
                        _promotionNotifications = value;
                      });
                    },
                    contentPadding: EdgeInsets.only(
                      left: isSmallScreen ? 0 : 16,
                      right: isSmallScreen ? 0 : 16,
                    ),
                  ),
                  SwitchListTile(
                    title: Text(
                      'Stock Alerts',
                      style: TextStyle(fontSize: isSmallScreen ? 15 : 16),
                    ),
                    subtitle: Text(
                      'Get notified when items are back in stock',
                      style: TextStyle(fontSize: isSmallScreen ? 13 : 14),
                    ),
                    value: _stockNotifications,
                    onChanged: (value) {
                      setState(() {
                        _stockNotifications = value;
                      });
                    },
                    contentPadding: EdgeInsets.only(
                      left: isSmallScreen ? 0 : 16,
                      right: isSmallScreen ? 0 : 16,
                    ),
                  ),
                  const Divider(),
                  const SizedBox(height: 16),
                  Text(
                    'Notification Channels',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 16 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: Text(
                      'Email Notifications',
                      style: TextStyle(fontSize: isSmallScreen ? 15 : 16),
                    ),
                    subtitle: Text(
                      'Receive notifications via email',
                      style: TextStyle(fontSize: isSmallScreen ? 13 : 14),
                    ),
                    value: _emailNotifications,
                    onChanged: (value) {
                      setState(() {
                        _emailNotifications = value;
                      });
                    },
                    contentPadding: EdgeInsets.only(
                      left: isSmallScreen ? 0 : 16,
                      right: isSmallScreen ? 0 : 16,
                    ),
                  ),
                  SwitchListTile(
                    title: Text(
                      'Push Notifications',
                      style: TextStyle(fontSize: isSmallScreen ? 15 : 16),
                    ),
                    subtitle: Text(
                      'Receive push notifications on your device',
                      style: TextStyle(fontSize: isSmallScreen ? 13 : 14),
                    ),
                    value: _pushNotifications,
                    onChanged: (value) {
                      setState(() {
                        _pushNotifications = value;
                      });
                    },
                    contentPadding: EdgeInsets.only(
                      left: isSmallScreen ? 0 : 16,
                      right: isSmallScreen ? 0 : 16,
                    ),
                  ),
                  const Divider(),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Clear all notifications
                        setState(() {
                          notifications.clear();
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('All notifications cleared'),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade200,
                        foregroundColor: Colors.black,
                        minimumSize: Size(
                          double.infinity,
                          isSmallScreen ? 45 : 50,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        'Clear All Notifications',
                        style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
