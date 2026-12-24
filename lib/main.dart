import 'package:flutter/material.dart';

void main() {
  runApp(const VyoraApp());
}

class VyoraApp extends StatelessWidget {
  const VyoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VYORA',
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final pages = const [
    VideoPage(),
    ShopPage(),
    UploadPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'VYORA',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.play_circle_outline),
            label: 'वीडियो',
          ),
          NavigationDestination(
            icon: Icon(Icons.store),
            label: 'दुकान',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle),
            label: 'अपलोड',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'प्रोफाइल',
          ),
        ],
      ),
    );
  }
}

class VideoPage extends StatelessWidget {
  const VideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.play_circle_fill, size: 80, color: Colors.deepPurple),
          SizedBox(height: 16),
          Text('VYORA वीडियो में आपका स्वागत है'),
          Text('वीडियो फीचर आगे जोड़ा जाएगा।'),
        ],
      ),
    );
  }
}

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.store, size: 80, color: Colors.deepPurple),
          SizedBox(height: 16),
          Text('VYORA दुकान'),
          Text('दुकानों का फीचर आगे जोड़ा जाएगा।'),
        ],
      ),
    );
  }
}

class UploadPage extends StatelessWidget {
  const UploadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.cloud_upload, size: 80, color: Colors.deepPurple),
          SizedBox(height: 16),
          Text('वीडियो अपलोड'),
          Text('अपलोड सुविधा आगे जोड़ी जाएगी।'),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 40,
            child: Icon(Icons.person, size: 45),
          ),
          SizedBox(height: 16),
          Text('VYORA प्रोफाइल'),
          Text('आपका अकाउंट यहाँ दिखेगा।'),
        ],
      ),
    );
  }
}