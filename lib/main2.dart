import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notification UI',
      debugShowCheckedModeBanner: false,
      home: const NotificationPage(),
    );
  }
}

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> tabs = ["All", "Searcheye Ai", "System"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Notifications"),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.black,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
          tabs: tabs.map((e) => Tab(text: e)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildNotificationList(),
          _buildNotificationList(),
          _buildSystemList(),
        ],
      ),
    );
  }

  Widget _buildNotificationList() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _notificationCard(
          icon: Icons.search,
          title: "Searcheye Ai completed keywords research",
          subtitle: "for www.chron.io",
          time: "20h ago",
        ),
        _notificationCard(
          icon: Icons.search,
          title: "Searcheye Ai added 4 new competitors",
          subtitle: "to www.chron.io SEO campaign",
          time: "20h ago",
        ),
        _notificationCard(
          icon: Icons.analytics,
          title: "Searcheye Ai set GA tracking",
          subtitle: "for www.volke.com",
          time: "20h ago",
        ),
      ],
    );
  }

  Widget _buildSystemList() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _systemCard(
          type: "info",
          title: "Campaign updated",
        ),
        _systemCard(
          type: "error",
          title: "User deleted",
          message:
              "Are you sure you would like to remove this user? This action cannot be undone.",
        ),
        _systemCard(
          type: "success",
          title: "Changes saved",
        ),
      ],
    );
  }

  Widget _notificationCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String time,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green[100],
          child: Icon(icon, color: Colors.green),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: Text(time, style: const TextStyle(color: Colors.grey)),
      ),
    );
  }

  Widget _systemCard({required String type, required String title, String? message}) {
    IconData icon;
    Color color;

    switch (type) {
      case "error":
        icon = Icons.error;
        color = Colors.red;
        break;
      case "success":
        icon = Icons.check_circle;
        color = Colors.green;
        break;
      default:
        icon = Icons.info;
        color = Colors.blue;
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: color)),
                  if (message != null) ...[
                    const SizedBox(height: 5),
                    Text(message),
                  ]
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
