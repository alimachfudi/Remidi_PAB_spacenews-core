import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notification"),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("Latest Space News"),
            subtitle: Text("New article available"),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.rocket_launch),
            title: Text("SpaceX Launch Success"),
            subtitle: Text("Falcon mission completed"),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.public),
            title: Text("NASA Mission Update"),
            subtitle: Text("New discovery announced"),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.travel_explore),
            title: Text("James Webb Telescope"),
            subtitle: Text("Latest observation released"),
          ),
        ],
      ),
    );
  }
}