// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import '../models/book_model.dart';
//
// class BookCard extends StatelessWidget {
//   final Book book;
//   final VoidCallback? onSwap;
//   final VoidCallback? onEdit;
//   final VoidCallback? onDelete;
//
//   const BookCard({
//     super.key,
//     required this.book,
//     this.onSwap,
//     this.onEdit,
//     this.onDelete,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       elevation: 2,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (book.imageUrl != null)
//               Container(
//                 height: 200,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   image: DecorationImage(
//                     image: CachedNetworkImageProvider(book.imageUrl!),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//             const SizedBox(height: 12),
//             Text(
//               book.title,
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//             const SizedBox(height: 4),
//             Text(
//               'by ${book.author}',
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey[600],
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               book.description,
//               style: const TextStyle(fontSize: 14),
//               maxLines: 3,
//               overflow: TextOverflow.ellipsis,
//             ),
//             const SizedBox(height: 12),
//             Row(
//               children: [
//                 Chip(
//                   label: Text(
//                     book.condition,
//                     style: const TextStyle(fontSize: 12),
//                   ),
//                   backgroundColor: _getConditionColor(book.condition),
//                 ),
//                 const Spacer(),
//                 if (onSwap != null)
//                   ElevatedButton.icon(
//                     onPressed: onSwap,
//                     icon: const Icon(Icons.swap_horiz, size: 18),
//                     label: const Text('Swap'),
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     ),
//                   ),
//                 if (!book.isAvailable)
//                   Chip(
//                     label: const Text(
//                       'Pending Swap',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                     backgroundColor: Colors.orange[100],
//                   ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Row(
//               children: [
//                 Icon(Icons.person, size: 16, color: Colors.grey),
//                 const SizedBox(width: 4),
//                 Text(
//                   'Posted by: ${book.ownerName}',
//                   style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//                 ),
//                 const Spacer(),
//                 if (onEdit != null)
//                   IconButton(
//                     icon: const Icon(Icons.edit, size: 18),
//                     onPressed: onEdit,
//                     tooltip: 'Edit',
//                   ),
//                 if (onDelete != null)
//                   IconButton(
//                     icon: const Icon(Icons.delete, size: 18, color: Colors.red),
//                     onPressed: onDelete,
//                     tooltip: 'Delete',
//                   ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Color? _getConditionColor(String condition) {
//     switch (condition.toLowerCase()) {
//       case 'new':
//         return Colors.green[100];
//       case 'like new':
//         return Colors.blue[100];
//       case 'good':
//         return Colors.yellow[100];
//       case 'used':
//         return Colors.orange[100];
//       default:
//         return Colors.grey[100];
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/book_model.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback? onSwap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const BookCard({
    super.key,
    required this.book,
    this.onSwap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book Image
            if (book.imageUrl != null && book.imageUrl!.isNotEmpty)
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(book.imageUrl!),
                    fit: BoxFit.cover,
                  ),
                ),
              )
            else
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.book, size: 48, color: Colors.grey),
              ),

            const SizedBox(height: 12),
            Text(
              book.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              'by ${book.author}',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              book.description,
              style: const TextStyle(fontSize: 14),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Chip(
                  label: Text(
                    book.condition,
                    style: const TextStyle(fontSize: 12),
                  ),
                  backgroundColor: _getConditionColor(book.condition),
                ),
                const Spacer(),
                if (onSwap != null)
                  ElevatedButton.icon(
                    onPressed: onSwap,
                    icon: const Icon(Icons.swap_horiz, size: 18),
                    label: const Text('Swap'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                  ),
                if (!book.isAvailable)
                  Chip(
                    label: const Text(
                      'Pending Swap',
                      style: TextStyle(fontSize: 12),
                    ),
                    backgroundColor: Colors.orange[100],
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.person, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  'Posted by: ${book.ownerName}',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                const Spacer(),
                if (onEdit != null)
                  IconButton(
                    icon: const Icon(Icons.edit, size: 18),
                    onPressed: onEdit,
                    tooltip: 'Edit',
                  ),
                if (onDelete != null)
                  IconButton(
                    icon: const Icon(Icons.delete, size: 18, color: Colors.red),
                    onPressed: onDelete,
                    tooltip: 'Delete',
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color? _getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'new':
        return Colors.green[100];
      case 'like new':
        return Colors.blue[100];
      case 'good':
        return Colors.yellow[100];
      case 'used':
        return Colors.orange[100];
      default:
        return Colors.grey[100];
    }
  }
}