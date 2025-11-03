// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../providers/swap_provider.dart';
// import '../../models/swap_model.dart';
//
// class OffersScreen extends StatelessWidget {
//   const OffersScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final swapProvider = Provider.of<SwapProvider>(context);
//
//     return DefaultTabController(
//       length: 2,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('Swap Offers'),
//           bottom: TabBar(
//             tabs: [
//               Tab(text: 'Received (${swapProvider.receivedSwaps.length})'),
//               Tab(text: 'Sent (${swapProvider.sentSwaps.length})'),
//             ],
//           ),
//         ),
//         body: TabBarView(
//           children: [
//             // Received Swaps Tab
//             swapProvider.isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : swapProvider.receivedSwaps.isEmpty
//                 ? const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.swap_horiz, size: 64, color: Colors.grey),
//                   SizedBox(height: 16),
//                   Text(
//                     'No swap requests received',
//                     style: TextStyle(fontSize: 18, color: Colors.grey),
//                   ),
//                 ],
//               ),
//             )
//                 : ListView.builder(
//               itemCount: swapProvider.receivedSwaps.length,
//               itemBuilder: (context, index) {
//                 final swap = swapProvider.receivedSwaps[index];
//                 return _buildSwapCard(context, swap, true, swapProvider);
//               },
//             ),
//
//             // Sent Swaps Tab
//             swapProvider.isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : swapProvider.sentSwaps.isEmpty
//                 ? const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.send, size: 64, color: Colors.grey),
//                   SizedBox(height: 16),
//                   Text(
//                     'No swap requests sent',
//                     style: TextStyle(fontSize: 18, color: Colors.grey),
//                   ),
//                 ],
//               ),
//             )
//                 : ListView.builder(
//               itemCount: swapProvider.sentSwaps.length,
//               itemBuilder: (context, index) {
//                 final swap = swapProvider.sentSwaps[index];
//                 return _buildSwapCard(context, swap, false, swapProvider);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSwapCard(BuildContext context, Swap swap, bool isReceived, SwapProvider swapProvider) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               swap.bookTitle,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               isReceived
//                   ? 'Requested by: ${swap.requesterName}'
//                   : 'Requested from: ${swap.bookOwnerName}',
//               style: TextStyle(color: Colors.grey[600]),
//             ),
//             const SizedBox(height: 8),
//             Chip(
//               label: Text(
//                 _getStatusText(swap.status),
//                 style: const TextStyle(color: Colors.white),
//               ),
//               backgroundColor: _getStatusColor(swap.status),
//             ),
//             const SizedBox(height: 12),
//             if (isReceived && swap.status == SwapStatus.pending)
//               Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton(
//                       onPressed: () => _updateSwapStatus(context, swapProvider, swap.id!, SwapStatus.rejected),
//                       child: const Text('Reject'),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () => _updateSwapStatus(context, swapProvider, swap.id!, SwapStatus.accepted),
//                       child: const Text('Accept'),
//                     ),
//                   ),
//                 ],
//               ),
//             if (swap.status == SwapStatus.accepted)
//               ElevatedButton(
//                 onPressed: () => _startChat(context, swap),
//                 child: const Text('Start Chat'),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   String _getStatusText(SwapStatus status) {
//     switch (status) {
//       case SwapStatus.pending:
//         return 'Pending';
//       case SwapStatus.accepted:
//         return 'Accepted';
//       case SwapStatus.rejected:
//         return 'Rejected';
//       case SwapStatus.completed:
//         return 'Completed';
//     }
//   }
//
//   Color _getStatusColor(SwapStatus status) {
//     switch (status) {
//       case SwapStatus.pending:
//         return Colors.orange;
//       case SwapStatus.accepted:
//         return Colors.green;
//       case SwapStatus.rejected:
//         return Colors.red;
//       case SwapStatus.completed:
//         return Colors.blue;
//     }
//   }
//
//   Future<void> _updateSwapStatus(
//       BuildContext context,
//       SwapProvider swapProvider,
//       String swapId,
//       SwapStatus status,
//       ) async {
//     try {
//       await swapProvider.updateSwapStatus(swapId, status);
//
//       String message = status == SwapStatus.accepted
//           ? 'Swap request accepted!'
//           : 'Swap request rejected.';
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(message)),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error updating swap: $e'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   void _startChat(BuildContext context, Swap swap) {
//     // TODO: Implement chat functionality
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Chat feature coming soon!')),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../providers/swap_provider.dart';
// import '../../providers/auth_provider.dart';
// import '../../models/swap_model.dart';
//
// class OffersScreen extends StatelessWidget {
//   const OffersScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final swapProvider = Provider.of<SwapProvider>(context);
//     final authProvider = Provider.of<AuthProvider>(context);
//
//     // Ensure provider is initialized
//     if (!swapProvider.isLoading && swapProvider.receivedSwaps.isEmpty && swapProvider.sentSwaps.isEmpty) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         swapProvider.initialize(authProvider.user!.uid);
//       });
//     }
//
//     return DefaultTabController(
//       length: 2,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('Swap Offers'),
//           bottom: TabBar(
//             tabs: [
//               Tab(text: 'Received (${swapProvider.receivedSwaps.length})'),
//               Tab(text: 'Sent (${swapProvider.sentSwaps.length})'),
//             ],
//           ),
//         ),
//         body: _buildBody(swapProvider),
//       ),
//     );
//   }
//
//   Widget _buildBody(SwapProvider swapProvider) {
//     if (swapProvider.error != null) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.error, size: 64, color: Colors.red),
//             const SizedBox(height: 16),
//             const Text(
//               'Error Loading Swaps',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               swapProvider.error!,
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: Colors.grey),
//             ),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () => swapProvider.clearError(),
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       );
//     }
//
//     return TabBarView(
//       children: [
//         // Received Swaps Tab
//         swapProvider.isLoading && swapProvider.receivedSwaps.isEmpty
//             ? const Center(child: CircularProgressIndicator())
//             : swapProvider.receivedSwaps.isEmpty
//             ? const Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.swap_horiz, size: 64, color: Colors.grey),
//               SizedBox(height: 16),
//               Text(
//                 'No swap requests received',
//                 style: TextStyle(fontSize: 18, color: Colors.grey),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'When someone requests to swap your book,\nit will appear here.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(color: Colors.grey),
//               ),
//             ],
//           ),
//         )
//             : ListView.builder(
//           itemCount: swapProvider.receivedSwaps.length,
//           itemBuilder: (context, index) {
//             final swap = swapProvider.receivedSwaps[index];
//             return _buildSwapCard(context, swap, true, swapProvider);
//           },
//         ),
//
//         // Sent Swaps Tab
//         swapProvider.isLoading && swapProvider.sentSwaps.isEmpty
//             ? const Center(child: CircularProgressIndicator())
//             : swapProvider.sentSwaps.isEmpty
//             ? const Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.send, size: 64, color: Colors.grey),
//               SizedBox(height: 16),
//               Text(
//                 'No swap requests sent',
//                 style: TextStyle(fontSize: 18, color: Colors.grey),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'Your swap requests will appear here.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(color: Colors.grey),
//               ),
//             ],
//           ),
//         )
//             : ListView.builder(
//           itemCount: swapProvider.sentSwaps.length,
//           itemBuilder: (context, index) {
//             final swap = swapProvider.sentSwaps[index];
//             return _buildSwapCard(context, swap, false, swapProvider);
//           },
//         ),
//       ],
//     );
//   }
//
//   Widget _buildSwapCard(BuildContext context, Swap swap, bool isReceived, SwapProvider swapProvider) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               swap.bookTitle,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               isReceived
//                   ? 'Requested by: ${swap.requesterName}'
//                   : 'Requested from: ${swap.bookOwnerName}',
//               style: TextStyle(color: Colors.grey[600]),
//             ),
//             const SizedBox(height: 8),
//             Chip(
//               label: Text(
//                 _getStatusText(swap.status),
//                 style: const TextStyle(color: Colors.white),
//               ),
//               backgroundColor: _getStatusColor(swap.status),
//             ),
//             const SizedBox(height: 12),
//             if (isReceived && swap.status == SwapStatus.pending)
//               Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton(
//                       onPressed: () => _updateSwapStatus(context, swapProvider, swap.id!, SwapStatus.rejected),
//                       child: const Text('Reject'),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () => _updateSwapStatus(context, swapProvider, swap.id!, SwapStatus.accepted),
//                       child: const Text('Accept'),
//                     ),
//                   ),
//                 ],
//               ),
//             if (swap.status == SwapStatus.accepted)
//               ElevatedButton(
//                 onPressed: () => _startChat(context, swap),
//                 child: const Text('Start Chat'),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   String _getStatusText(SwapStatus status) {
//     switch (status) {
//       case SwapStatus.pending:
//         return 'Pending';
//       case SwapStatus.accepted:
//         return 'Accepted';
//       case SwapStatus.rejected:
//         return 'Rejected';
//       case SwapStatus.completed:
//         return 'Completed';
//     }
//   }
//
//   Color _getStatusColor(SwapStatus status) {
//     switch (status) {
//       case SwapStatus.pending:
//         return Colors.orange;
//       case SwapStatus.accepted:
//         return Colors.green;
//       case SwapStatus.rejected:
//         return Colors.red;
//       case SwapStatus.completed:
//         return Colors.blue;
//     }
//   }
//
//   Future<void> _updateSwapStatus(
//       BuildContext context,
//       SwapProvider swapProvider,
//       String swapId,
//       SwapStatus status,
//       ) async {
//     try {
//       await swapProvider.updateSwapStatus(swapId, status);
//
//       String message = status == SwapStatus.accepted
//           ? 'Swap request accepted!'
//           : 'Swap request rejected.';
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(message)),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error updating swap: $e'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   void _startChat(BuildContext context, Swap swap) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Chat feature coming soon!')),
//     );
//   }
// }
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/swap_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/swap_model.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final swapProvider = Provider.of<SwapProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);

    // Initialize if not already initialized
    if (!swapProvider.isLoading && swapProvider.receivedSwaps.isEmpty && swapProvider.sentSwaps.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (authProvider.user != null) {
          swapProvider.initialize(authProvider.user!.uid);
        }
      });
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Swap Offers'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Received (${swapProvider.receivedSwaps.length})'),
              Tab(text: 'Sent (${swapProvider.sentSwaps.length})'),
            ],
          ),
        ),
        body: _buildBody(swapProvider, authProvider),
      ),
    );
  }

  Widget _buildBody(SwapProvider swapProvider, AuthProvider authProvider) {
    if (swapProvider.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Error Loading Swaps',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              swapProvider.error!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                swapProvider.clearError();
                if (authProvider.user != null) {
                  swapProvider.initialize(authProvider.user!.uid);
                }
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    return TabBarView(
      children: [
        // Received Swaps Tab
        _buildSwapsList(swapProvider.receivedSwaps, true, swapProvider),

        // Sent Swaps Tab
        _buildSwapsList(swapProvider.sentSwaps, false, swapProvider),
      ],
    );
  }

  Widget _buildSwapsList(List<Swap> swaps, bool isReceived, SwapProvider swapProvider) {
    if (swapProvider.isLoading && swaps.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (swaps.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(isReceived ? Icons.swap_horiz : Icons.send, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              isReceived ? 'No swap requests received' : 'No swap requests sent',
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              isReceived
                  ? 'When someone requests to swap your book,\nit will appear here.'
                  : 'Your swap requests will appear here.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: swaps.length,
      itemBuilder: (context, index) {
        final swap = swaps[index];
        return _buildSwapCard(context, swap, isReceived, swapProvider);
      },
    );
  }

  Widget _buildSwapCard(BuildContext context, Swap swap, bool isReceived, SwapProvider swapProvider) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              swap.bookTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              isReceived
                  ? 'Requested by: ${swap.requesterName}'
                  : 'Requested from: ${swap.bookOwnerName}',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Chip(
                  label: Text(
                    _getStatusText(swap.status),
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: _getStatusColor(swap.status),
                ),
                const Spacer(),
                Text(
                  _formatDate(swap.createdAt),
                  style: TextStyle(color: Colors.grey[500], fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (isReceived && swap.status == SwapStatus.pending)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _updateSwapStatus(context, swapProvider, swap.id, SwapStatus.rejected),
                      child: const Text('Reject'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _updateSwapStatus(context, swapProvider, swap.id, SwapStatus.accepted),
                      child: const Text('Accept'),
                    ),
                  ),
                ],
              ),
            if (swap.status == SwapStatus.accepted)
              ElevatedButton.icon(
                onPressed: () => _startChat(context, swap),
                icon: const Icon(Icons.chat),
                label: const Text('Start Chat'),
              ),
          ],
        ),
      ),
    );
  }

  String _getStatusText(SwapStatus status) {
    switch (status) {
      case SwapStatus.pending:
        return 'Pending';
      case SwapStatus.accepted:
        return 'Accepted';
      case SwapStatus.rejected:
        return 'Rejected';
      case SwapStatus.completed:
        return 'Completed';
    }
  }

  Color _getStatusColor(SwapStatus status) {
    switch (status) {
      case SwapStatus.pending:
        return Colors.orange;
      case SwapStatus.accepted:
        return Colors.green;
      case SwapStatus.rejected:
        return Colors.red;
      case SwapStatus.completed:
        return Colors.blue;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _updateSwapStatus(
      BuildContext context,
      SwapProvider swapProvider,
      String swapId,
      SwapStatus status,
      ) async {
    try {
      await swapProvider.updateSwapStatus(swapId, status);

      String message = status == SwapStatus.accepted
          ? 'Swap request accepted!'
          : 'Swap request rejected.';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error updating swap: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _startChat(BuildContext context, Swap swap) {
    // Navigate to chat screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening chat...')),
    );
    // TODO: Implement chat navigation
  }
}