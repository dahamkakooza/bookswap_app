// import 'package:flutter/material.dart';
//
// class MainApp extends StatefulWidget {
//   const MainApp({super.key});
//
//   @override
//   State<MainApp> createState() => MainAppState();
// }
//
// class MainAppState extends State<MainApp> {
//   int _currentIndex = 0;
//
//   final List<Widget> _screens = [
//     const BrowseScreenPlaceholder(),
//     const MyListingsScreenPlaceholder(),
//     const OffersScreenPlaceholder(),
//     const ChatsScreenPlaceholder(),
//     const SettingsScreenPlaceholder(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('BookSwap'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//       ),
//       body: _screens[_currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (int index) => setState(() => _currentIndex = index),
//         type: BottomNavigationBarType.fixed,
//         items: const <BottomNavigationBarItem>[
//           BottomNavigationBarItem(
//             icon: Icon(Icons.explore),
//             label: 'Browse',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.library_books),
//             label: 'My Listings',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.swap_horiz),
//             label: 'Offers',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.chat),
//             label: 'Chats',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.settings),
//             label: 'Settings',
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // Placeholder screens for development
// class BrowseScreenPlaceholder extends StatelessWidget {
//   const BrowseScreenPlaceholder({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.explore, size: 64, color: Colors.blue),
//           SizedBox(height: 16),
//           Text(
//             'Browse Books',
//             style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 8),
//           Text('All available books will appear here'),
//         ],
//       ),
//     );
//   }
// }
//
// class MyListingsScreenPlaceholder extends StatelessWidget {
//   const MyListingsScreenPlaceholder({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.library_books, size: 64, color: Colors.green),
//           SizedBox(height: 16),
//           Text(
//             'My Listings',
//             style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 8),
//           Text('Your posted books will appear here'),
//         ],
//       ),
//     );
//   }
// }
//
// class OffersScreenPlaceholder extends StatelessWidget {
//   const OffersScreenPlaceholder({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.swap_horiz, size: 64, color: Colors.orange),
//           SizedBox(height: 16),
//           Text(
//             'Swap Offers',
//             style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 8),
//           Text('Your swap requests will appear here'),
//         ],
//       ),
//     );
//   }
// }
//
// class ChatsScreenPlaceholder extends StatelessWidget {
//   const ChatsScreenPlaceholder({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.chat, size: 64, color: Colors.purple),
//           SizedBox(height: 16),
//           Text(
//             'Chats',
//             style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 8),
//           Text('Your conversations will appear here'),
//         ],
//       ),
//     );
//   }
// }
//
// class SettingsScreenPlaceholder extends StatelessWidget {
//   const SettingsScreenPlaceholder({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.settings, size: 64, color: Colors.grey),
//           SizedBox(height: 16),
//           Text(
//             'Settings',
//             style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 8),
//           Text('App settings will appear here'),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'browse_screen.dart';
import 'my_listings_screen.dart';
import 'offers_screen.dart';
import 'chats_screen.dart';
import 'settings_screen.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => MainAppState();
}

class MainAppState extends State<MainApp> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    BrowseScreen(),
    MyListingsScreen(),
    OffersScreen(),
    ChatsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (int index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Browse',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books),
            label: 'My Listings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Offers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}