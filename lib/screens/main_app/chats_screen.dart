//
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../providers/chat_provider.dart';
// import '../../providers/auth_provider.dart';
// import 'chat_screen.dart';
//
// class ChatsScreen extends StatefulWidget {
//   const ChatsScreen({super.key});
//
//   @override
//   State<ChatsScreen> createState() => _ChatsScreenState();
// }
//
// class _ChatsScreenState extends State<ChatsScreen> {
//   @override
//   void initState() {
//     super.initState();
//     _initializeChats();
//   }
//
//   void _initializeChats() {
//     final authProvider = context.read<AuthProvider>();
//     final chatProvider = context.read<ChatProvider>();
//
//     if (authProvider.user != null && !chatProvider.isInitialized) {
//       chatProvider.initialize(authProvider.user!.uid);
//     }
//   }
//
//   void _navigateToChat(String chatId, String otherUserName) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => ChatScreen(
//           chatId: chatId,
//           otherUserName: otherUserName,
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final chatProvider = Provider.of<ChatProvider>(context);
//     final authProvider = Provider.of<AuthProvider>(context);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Chats'),
//       ),
//       body: chatProvider.isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : chatProvider.chats.isEmpty
//           ? const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.chat, size: 64, color: Colors.purple),
//             SizedBox(height: 16),
//             Text(
//               'No Chats Yet',
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 8),
//             Text('Your conversations will appear here'),
//             SizedBox(height: 16),
//             Text(
//               'Chats are automatically created when:\n• Your swap request is accepted\n• Someone accepts your swap request',
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.grey),
//             ),
//           ],
//         ),
//       )
//           : RefreshIndicator(
//         onRefresh: () async {
//           if (authProvider.user != null) {
//             chatProvider.initialize(authProvider.user!.uid);
//           }
//         },
//         child: ListView.builder(
//           itemCount: chatProvider.chats.length,
//           itemBuilder: (context, index) {
//             final chat = chatProvider.chats[index];
//             final otherUserName = chat.participant1 == authProvider.user!.uid
//                 ? chat.participant2Name
//                 : chat.participant1Name;
//
//             return Card(
//               margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//               child: ListTile(
//                 leading: const CircleAvatar(
//                   backgroundColor: Colors.blue,
//                   child: Icon(Icons.person, color: Colors.white),
//                 ),
//                 title: Text(
//                   otherUserName,
//                   style: const TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 subtitle: Text(
//                   chat.lastMessage ?? 'Start a conversation',
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 trailing: chat.lastMessageTime != null
//                     ? Text(
//                   _formatTime(chat.lastMessageTime!),
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: Colors.grey[600],
//                   ),
//                 )
//                     : null,
//                 onTap: () => _navigateToChat(chat.id, otherUserName),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   String _formatTime(DateTime date) {
//     final now = DateTime.now();
//     final difference = now.difference(date);
//
//     if (difference.inDays > 0) {
//       return '${difference.inDays}d';
//     } else if (difference.inHours > 0) {
//       return '${difference.inHours}h';
//     } else if (difference.inMinutes > 0) {
//       return '${difference.inMinutes}m';
//     } else {
//       return 'now';
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/chat_provider.dart';
import '../../providers/auth_provider.dart';
import '../chat/chat_screen.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  @override
  void initState() {
    super.initState();
    _initializeChats();
  }

  void _initializeChats() {
    final authProvider = context.read<AuthProvider>();
    final chatProvider = context.read<ChatProvider>();

    if (authProvider.user != null && !chatProvider.isInitialized) {
      chatProvider.initialize(authProvider.user!.uid);
    }
  }

  void _navigateToChat(String chatId, String otherUserName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(
          chatId: chatId,
          otherUserName: otherUserName,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final chatProvider = Provider.of<ChatProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
      ),
      body: chatProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : chatProvider.chats.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat, size: 64, color: Colors.purple),
            SizedBox(height: 16),
            Text(
              'No Chats Yet',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Your conversations will appear here'),
            SizedBox(height: 16),
            Text(
              'Chats are automatically created when:\n• Your swap request is accepted\n• Someone accepts your swap request',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      )
          : RefreshIndicator(
        onRefresh: () async {
          if (authProvider.user != null) {
            chatProvider.initialize(authProvider.user!.uid);
          }
        },
        child: ListView.builder(
          itemCount: chatProvider.chats.length,
          itemBuilder: (context, index) {
            final chat = chatProvider.chats[index];
            final otherUserName = chat.participant1 == authProvider.user!.uid
                ? chat.participant2Name
                : chat.participant1Name;

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: Text(
                  otherUserName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  chat.lastMessage ?? 'Start a conversation',
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: chat.lastMessageTime != null
                    ? Text(
                  _formatTime(chat.lastMessageTime!),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                )
                    : null,
                onTap: () => _navigateToChat(chat.id, otherUserName),
              ),
            );
          },
        ),
      ),
    );
  }

  String _formatTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'now';
    }
  }
}