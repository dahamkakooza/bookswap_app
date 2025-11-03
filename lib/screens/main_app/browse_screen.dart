// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../models/book_model.dart';
// import '../../providers/book_provider.dart';
// import '../../providers/auth_provider.dart';
// import '../../providers/swap_provider.dart';
// import '../../widgets/book_card.dart';
// import '../book/add_book_screen.dart';
//
// class BrowseScreen extends StatelessWidget {
//   const BrowseScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final bookProvider = Provider.of<BookProvider>(context);
//     final authProvider = Provider.of<AuthProvider>(context);
//     final swapProvider = Provider.of<SwapProvider>(context);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Browse Books'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.add),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => const AddBookScreen()),
//               );
//             },
//           ),
//         ],
//       ),
//       body: bookProvider.isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : bookProvider.books.isEmpty
//           ? const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.library_books, size: 64, color: Colors.grey),
//             SizedBox(height: 16),
//             Text(
//               'No books available',
//               style: TextStyle(fontSize: 18, color: Colors.grey),
//             ),
//             SizedBox(height: 8),
//             Text(
//               'Be the first to add a book!',
//               style: TextStyle(color: Colors.grey),
//             ),
//           ],
//         ),
//       )
//           : RefreshIndicator(
//         onRefresh: () async {
//           await bookProvider.initialize(authProvider.user!.uid);
//         },
//         child: ListView.builder(
//           itemCount: bookProvider.books.length,
//           itemBuilder: (context, index) {
//             final book = bookProvider.books[index];
//             return BookCard(
//               book: book,
//               onSwap: book.isAvailable &&
//                   book.ownerId != authProvider.user!.uid
//                   ? () => _requestSwap(context, book, swapProvider, authProvider)
//                   : null,
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   void _requestSwap(
//       BuildContext context,
//       Book book,
//       SwapProvider swapProvider,
//       AuthProvider authProvider,
//       ) async {
//     try {
//       await swapProvider.createSwap(
//         bookId: book.id!,
//         bookTitle: book.title,
//         bookOwnerId: book.ownerId,
//         bookOwnerName: book.ownerName,
//         requesterId: authProvider.user!.uid,
//         requesterName: authProvider.user!.fullName,
//       );
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Swap request sent to ${book.ownerName}!'),
//           duration: const Duration(seconds: 2),
//         ),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error sending swap request: $e'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
// }
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/book_model.dart';
import '../../providers/book_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/swap_provider.dart';
import '../../widgets/book_card.dart';
import '../book/add_book_screen.dart';

class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final swapProvider = Provider.of<SwapProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Browse Books'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddBookScreen()),
              );
            },
          ),
        ],
      ),
      body: bookProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : bookProvider.books.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.library_books, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No books available',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              'Be the first to add a book!',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      )
          : RefreshIndicator(
        onRefresh: () async {
          await bookProvider.initialize(authProvider.user!.uid);
        },
        child: ListView.builder(
          itemCount: bookProvider.books.length,
          itemBuilder: (context, index) {
            final book = bookProvider.books[index];
            return BookCard(
              book: book,
              onSwap: book.isAvailable &&
                  book.ownerId != authProvider.user!.uid
                  ? () => _requestSwap(context, book, swapProvider, authProvider)
                  : null,
            );
          },
        ),
      ),
    );
  }

  void _requestSwap(
      BuildContext context,
      Book book,
      SwapProvider swapProvider,
      AuthProvider authProvider,
      ) async {
    try {
      await swapProvider.createSwap(
        bookId: book.id!,
        bookTitle: book.title,
        bookOwnerId: book.ownerId,
        bookOwnerName: book.ownerName,
        requesterName: authProvider.user!.fullName,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Swap request sent to ${book.ownerName}!'),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error sending swap request: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}