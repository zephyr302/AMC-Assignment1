import 'package:flutter/material.dart';

void main() => runApp(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Home(),
      ),
    );

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool showChat = false;

  // One menu row: rounded tile that closes the drawer when tapped
  Widget _menuItem(IconData icon, String label) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.tealAccent),
        title: Text(label, style: const TextStyle(color: Colors.white)),
        onTap: () => Navigator.of(context).pop(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,

      // New dark drawer
      drawer: Drawer(
        width: 270,
        backgroundColor: const Color(0xFF0F2F2F),
        shape: const RoundedRectangleBorder(), // square edges
        child: SafeArea(
          child: Column(
            children: [
              // Profile header
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 24, 16, 24),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.tealAccent,
                      child: Icon(Icons.person, size: 32, color: Colors.black),
                    ),
                    SizedBox(width: 14),
                    Text(
                      'Hello, Jed',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              _menuItem(Icons.dashboard, 'Dashboard'),
              _menuItem(Icons.person_outline, 'Profile'),
              _menuItem(Icons.settings, 'Settings'),

              const Spacer(),

              // Bottom row
              _menuItem(Icons.logout, 'Log out'),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Stack(
          children: [
            // Burger, top left
            Positioned(
              top: 8,
              left: 8,
              child: IconButton(
                iconSize: 32,
                icon: const Icon(Icons.menu),
                onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              ),
            ),

            // Popup, sits above the chat icon
            if (showChat)
              Positioned(
                right: 16,
                bottom: 90,
                child: Card(
                  elevation: 6,
                  child: SizedBox(
                    width: 250,
                    height: 280,
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                          child: IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => setState(() => showChat = false),
                          ),
                        ),
                        const Expanded(
                          child: Center(child: Text('Hello!')),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: TextField(
                            decoration: const InputDecoration(
                              hintText: 'Type here',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Chat icon, bottom right
            Positioned(
              right: 16,
              bottom: 16,
              child: CircleAvatar(
                radius: 28,
                backgroundColor: Colors.teal,
                child: IconButton(
                  iconSize: 28,
                  color: Colors.white,
                  icon: const Icon(Icons.chat_bubble),
                  onPressed: () => setState(() => showChat = !showChat),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}