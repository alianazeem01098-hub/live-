import 'package:flutter/material.dart';

void main() => runApp(LiveRoomApp());

class LiveRoomApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Live Room',
      theme: ThemeData(primarySwatch: Colors.purple, brightness: Brightness.dark),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final rooms = [
    {'name': 'Hindi Chat Room', 'users': '1.2k', 'emoji': '🎤'},
    {'name': 'Music Lovers', 'users': '856', 'emoji': '🎵'},
    {'name': 'Gaming Zone', 'users': '2.1k', 'emoji': '🎮'},
    {'name': 'Late Night Talks', 'users': '643', 'emoji': '🌙'},
    {'name': 'Shayari Room', 'users': '980', 'emoji': '❤️'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('🔴 Live Room'), centerTitle: true),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            margin: EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              CircleAvatar(radius: 28, child: Text('A', style: TextStyle(fontSize: 24))),
              SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Welcome Back!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('Join a live room now'),
              ]),
            ]),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: rooms.length,
              itemBuilder: (context, i) {
                final r = rooms[i];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Text(r['emoji']!, style: TextStyle(fontSize: 30)),
                    title: Text(r['name']!),
                    subtitle: Text('${r['users']} watching'),
                    trailing: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Joined ${r['name']}')));
                      },
                      child: Text('Join'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.live_tv), label: 'Live'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
