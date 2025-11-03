// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:provider/provider.dart';
// import '../../providers/auth_provider.dart';
// import '../../providers/book_provider.dart';
// import '../../models/book_model.dart';
//
// class AddBookScreen extends StatefulWidget {
//   final Book? book;
//   const AddBookScreen({super.key, this.book});
//
//   @override
//   State<AddBookScreen> createState() => AddBookScreenState();
// }
//
// class AddBookScreenState extends State<AddBookScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _titleController = TextEditingController();
//   final _authorController = TextEditingController();
//   final _descriptionController = TextEditingController();
//
//   String _selectedCondition = 'Good';
//   File? _imageFile;
//   bool _isLoading = false;
//
//   final List<String> _conditions = ['New', 'Like New', 'Good', 'Used'];
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.book != null) {
//       _titleController.text = widget.book!.title;
//       _authorController.text = widget.book!.author;
//       _descriptionController.text = widget.book!.description;
//       _selectedCondition = widget.book!.condition;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final bookProvider = Provider.of<BookProvider>(context);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.book == null ? 'Add Book' : 'Edit Book'),
//         actions: [
//           if (widget.book != null)
//             IconButton(
//               icon: const Icon(Icons.delete, color: Colors.red),
//               onPressed: _isLoading ? null : () => _deleteBook(bookProvider),
//             ),
//         ],
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               GestureDetector(
//                 onTap: _pickImage,
//                 child: Container(
//                   height: 200,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(8),
//                     border: Border.all(color: Colors.grey.shade400),
//                   ),
//                   child: _imageFile != null
//                       ? Image.file(_imageFile!, fit: BoxFit.cover)
//                       : widget.book?.imageUrl != null
//                       ? Image.network(
//                     widget.book!.imageUrl!,
//                     fit: BoxFit.cover,
//                   )
//                       : const Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.camera_alt, size: 48, color: Colors.grey),
//                       SizedBox(height: 8),
//                       Text('Tap to add book cover', style: TextStyle(color: Colors.grey)),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _titleController,
//                 decoration: const InputDecoration(
//                   labelText: 'Book Title',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter book title';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _authorController,
//                 decoration: const InputDecoration(
//                   labelText: 'Author',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter author name';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 value: _selectedCondition,
//                 decoration: const InputDecoration(
//                   labelText: 'Condition',
//                   border: OutlineInputBorder(),
//                 ),
//                 items: _conditions.map((String condition) {
//                   return DropdownMenuItem<String>(
//                     value: condition,
//                     child: Text(condition),
//                   );
//                 }).toList(),
//                 onChanged: (String? newValue) {
//                   setState(() {
//                     _selectedCondition = newValue!;
//                   });
//                 },
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _descriptionController,
//                 maxLines: 4,
//                 decoration: const InputDecoration(
//                   labelText: 'Description',
//                   border: OutlineInputBorder(),
//                   alignLabelWithHint: true,
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter book description';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 24),
//               ElevatedButton(
//                 onPressed: _saveBook,
//                 child: Text(widget.book == null ? 'Add Book' : 'Update Book'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Future<void> _pickImage() async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: ImageSource.gallery);
//
//     if (pickedFile != null) {
//       setState(() {
//         _imageFile = File(pickedFile.path);
//       });
//     }
//   }
//
//   Future<void> _saveBook() async {
//     if (_formKey.currentState!.validate()) {
//       setState(() => _isLoading = true);
//
//       final bookProvider = Provider.of<BookProvider>(context, listen: false);
//       final authProvider = context.read<AuthProvider>();
//
//       try {
//         final book = Book(
//           id: widget.book?.id,
//           title: _titleController.text.trim(),
//           author: _authorController.text.trim(),
//           condition: _selectedCondition,
//           description: _descriptionController.text.trim(),
//           ownerId: authProvider.user!.uid,
//           ownerName: authProvider.user!.fullName,
//           imageUrl: widget.book?.imageUrl,
//           createdAt: widget.book?.createdAt ?? DateTime.now(),
//           isAvailable: widget.book?.isAvailable ?? true,
//         );
//
//         if (widget.book == null) {
//           await bookProvider.addBook(book, _imageFile);
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Book added successfully!')),
//           );
//         } else {
//           await bookProvider.updateBook(book, _imageFile);
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Book updated successfully!')),
//           );
//         }
//
//         Navigator.pop(context);
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error: $e')),
//         );
//       } finally {
//         setState(() => _isLoading = false);
//       }
//     }
//   }
//
//   Future<void> _deleteBook(BookProvider bookProvider) async {
//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Delete Book'),
//         content: const Text('Are you sure you want to delete this book?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context, false),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () => Navigator.pop(context, true),
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//
//     if (confirmed == true && widget.book != null) {
//       setState(() => _isLoading = true);
//
//       try {
//         await bookProvider.deleteBook(widget.book!);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Book deleted successfully!')),
//         );
//         Navigator.pop(context);
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error: $e')),
//         );
//       } finally {
//         setState(() => _isLoading = false);
//       }
//     }
//   }
//
//   @override
//   void dispose() {
//     _titleController.dispose();
//     _authorController.dispose();
//     _descriptionController.dispose();
//     super.dispose();
//   }
// }
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:provider/provider.dart';
// import '../../providers/book_provider.dart';
// import '../../providers/auth_provider.dart';
// import '../../models/book_model.dart';
//
// class AddBookScreen extends StatefulWidget {
//   final Book? book;
//   const AddBookScreen({super.key, this.book});
//
//   @override
//   State<AddBookScreen> createState() => AddBookScreenState();
// }
//
// class AddBookScreenState extends State<AddBookScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _titleController = TextEditingController();
//   final _authorController = TextEditingController();
//   final _descriptionController = TextEditingController();
//
//   String _selectedCondition = 'Good';
//   File? _imageFile;
//   bool _isLoading = false;
//
//   final List<String> _conditions = ['New', 'Like New', 'Good', 'Used'];
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.book != null) {
//       _titleController.text = widget.book!.title;
//       _authorController.text = widget.book!.author;
//       _descriptionController.text = widget.book!.description;
//       _selectedCondition = widget.book!.condition;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final bookProvider = Provider.of<BookProvider>(context);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.book == null ? 'Add Book' : 'Edit Book'),
//         actions: [
//           if (widget.book != null)
//             IconButton(
//               icon: const Icon(Icons.delete, color: Colors.red),
//               onPressed: _isLoading ? null : () => _deleteBook(bookProvider),
//             ),
//         ],
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               // Image Picker Section
//               GestureDetector(
//                 onTap: _pickImage,
//                 child: Container(
//                   height: 200,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(8),
//                     border: Border.all(color: Colors.grey.shade400),
//                   ),
//                   child: _buildImagePreview(),
//                 ),
//               ),
//               const SizedBox(height: 16),
//
//               // Book Title
//               TextFormField(
//                 controller: _titleController,
//                 decoration: const InputDecoration(
//                   labelText: 'Book Title',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter book title';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),
//
//               // Author
//               TextFormField(
//                 controller: _authorController,
//                 decoration: const InputDecoration(
//                   labelText: 'Author',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter author name';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),
//
//               // Condition Dropdown
//               DropdownButtonFormField<String>(
//                 value: _selectedCondition,
//                 decoration: const InputDecoration(
//                   labelText: 'Condition',
//                   border: OutlineInputBorder(),
//                 ),
//                 items: _conditions.map((String condition) {
//                   return DropdownMenuItem<String>(
//                     value: condition,
//                     child: Text(condition),
//                   );
//                 }).toList(),
//                 onChanged: (String? newValue) {
//                   setState(() {
//                     _selectedCondition = newValue!;
//                   });
//                 },
//               ),
//               const SizedBox(height: 16),
//
//               // Description
//               TextFormField(
//                 controller: _descriptionController,
//                 maxLines: 4,
//                 decoration: const InputDecoration(
//                   labelText: 'Description',
//                   border: OutlineInputBorder(),
//                   alignLabelWithHint: true,
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter book description';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 24),
//
//               // Save Button
//               ElevatedButton(
//                 onPressed: _saveBook,
//                 child: Text(widget.book == null ? 'Add Book' : 'Update Book'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildImagePreview() {
//     if (_imageFile != null) {
//       return Image.file(_imageFile!, fit: BoxFit.cover);
//     } else if (widget.book?.imageUrl != null) {
//       return Image.network(
//         widget.book!.imageUrl!,
//         fit: BoxFit.cover,
//         errorBuilder: (context, error, stackTrace) {
//           return _buildPlaceholder();
//         },
//       );
//     } else {
//       return _buildPlaceholder();
//     }
//   }
//
//   Widget _buildPlaceholder() {
//     return const Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(Icons.camera_alt, size: 48, color: Colors.grey),
//         SizedBox(height: 8),
//         Text('Tap to add book cover', style: TextStyle(color: Colors.grey)),
//         SizedBox(height: 4),
//         Text('Gallery access required', style: TextStyle(color: Colors.grey, fontSize: 12)),
//       ],
//     );
//   }
//
//   Future<void> _pickImage() async {
//     try {
//       final ImagePicker picker = ImagePicker();
//
//       // Show option dialog
//       final ImageSource? source = await showDialog<ImageSource>(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: const Text('Select Image Source'),
//           content: const Text('Choose where to get the image from'),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context, ImageSource.gallery),
//               child: const Text('Gallery'),
//             ),
//             TextButton(
//               onPressed: () => Navigator.pop(context, ImageSource.camera),
//               child: const Text('Camera'),
//             ),
//           ],
//         ),
//       );
//
//       if (source != null) {
//         final XFile? pickedFile = await picker.pickImage(
//           source: source,
//           maxWidth: 800,
//           maxHeight: 800,
//           imageQuality: 80,
//         );
//
//         if (pickedFile != null) {
//           setState(() {
//             _imageFile = File(pickedFile.path);
//           });
//         }
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error picking image: $e'),
//           backgroundColor: Colors.red,
//           duration: const Duration(seconds: 3),
//         ),
//       );
//     }
//   }
//
//   Future<void> _saveBook() async {
//     if (_formKey.currentState!.validate()) {
//       setState(() => _isLoading = true);
//
//       final bookProvider = Provider.of<BookProvider>(context, listen: false);
//       final authProvider = context.read<AuthProvider>();
//
//       try {
//         final book = Book(
//           id: widget.book?.id,
//           title: _titleController.text.trim(),
//           author: _authorController.text.trim(),
//           condition: _selectedCondition,
//           description: _descriptionController.text.trim(),
//           ownerId: authProvider.user!.uid,
//           ownerName: authProvider.user!.fullName,
//           imageUrl: widget.book?.imageUrl,
//           createdAt: widget.book?.createdAt ?? DateTime.now(),
//           isAvailable: widget.book?.isAvailable ?? true,
//         );
//
//         if (widget.book == null) {
//           await bookProvider.addBook(book, _imageFile);
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Book added successfully!')),
//           );
//         } else {
//           await bookProvider.updateBook(book, _imageFile);
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Book updated successfully!')),
//           );
//         }
//
//         Navigator.pop(context);
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Error saving book: $e'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       } finally {
//         if (mounted) {
//           setState(() => _isLoading = false);
//         }
//       }
//     }
//   }
//
//   Future<void> _deleteBook(BookProvider bookProvider) async {
//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Delete Book'),
//         content: const Text('Are you sure you want to delete this book?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context, false),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () => Navigator.pop(context, true),
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//
//     if (confirmed == true && widget.book != null) {
//       setState(() => _isLoading = true);
//
//       try {
//         await bookProvider.deleteBook(widget.book!);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Book deleted successfully!')),
//         );
//         Navigator.pop(context);
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error deleting book: $e')),
//         );
//       } finally {
//         if (mounted) {
//           setState(() => _isLoading = false);
//         }
//       }
//     }
//   }
//
//   @override
//   void dispose() {
//     _titleController.dispose();
//     _authorController.dispose();
//     _descriptionController.dispose();
//     super.dispose();
//   }
// }
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/book_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/book_model.dart';

class AddBookScreen extends StatefulWidget {
  final Book? book;
  const AddBookScreen({super.key, this.book});

  @override
  State<AddBookScreen> createState() => AddBookScreenState();
}

class AddBookScreenState extends State<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imageUrlController = TextEditingController();

  String _selectedCondition = 'Good';
  bool _isLoading = false;

  final List<String> _conditions = ['New', 'Like New', 'Good', 'Used'];

  @override
  void initState() {
    super.initState();
    if (widget.book != null) {
      _titleController.text = widget.book!.title;
      _authorController.text = widget.book!.author;
      _descriptionController.text = widget.book!.description;
      _imageUrlController.text = widget.book!.imageUrl ?? '';
      _selectedCondition = widget.book!.condition;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book == null ? 'Add Book' : 'Edit Book'),
        actions: [
          if (widget.book != null)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: _isLoading ? null : () => _deleteBook(bookProvider),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Image URL Input
              TextFormField(
                controller: _imageUrlController,
                decoration: const InputDecoration(
                  labelText: 'Book Cover Image URL',
                  border: OutlineInputBorder(),
                  hintText: 'Paste image URL from the web',
                ),
              ),
              const SizedBox(height: 16),

              // Image Preview
              if (_imageUrlController.text.isNotEmpty)
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[400]!),
                  ),
                  child: Image.network(
                    _imageUrlController.text,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildPlaceholder();
                    },
                  ),
                )
              else
                _buildPlaceholder(),

              const SizedBox(height: 16),

              // Book Title
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Book Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter book title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Author
              TextFormField(
                controller: _authorController,
                decoration: const InputDecoration(
                  labelText: 'Author',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter author name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Condition Dropdown
              DropdownButtonFormField<String>(
                initialValue: _selectedCondition,
                decoration: const InputDecoration(
                  labelText: 'Condition',
                  border: OutlineInputBorder(),
                ),
                items: _conditions.map((String condition) {
                  return DropdownMenuItem<String>(
                    value: condition,
                    child: Text(condition),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedCondition = newValue!;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Description
              TextFormField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter book description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Save Button
              ElevatedButton(
                onPressed: _saveBook,
                child: Text(widget.book == null ? 'Add Book' : 'Update Book'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[400]!),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image, size: 48, color: Colors.grey),
          SizedBox(height: 8),
          Text('Add image URL above to see preview', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Future<void> _saveBook() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final bookProvider = Provider.of<BookProvider>(context, listen: false);
      final authProvider = context.read<AuthProvider>();

      try {
        final book = Book(
          id: widget.book?.id,
          title: _titleController.text.trim(),
          author: _authorController.text.trim(),
          condition: _selectedCondition,
          description: _descriptionController.text.trim(),
          ownerId: authProvider.user!.uid,
          ownerName: authProvider.user!.fullName,
          imageUrl: _imageUrlController.text.trim().isEmpty
              ? null
              : _imageUrlController.text.trim(),
          createdAt: widget.book?.createdAt ?? DateTime.now(),
          isAvailable: widget.book?.isAvailable ?? true,
        );

        if (widget.book == null) {
          await bookProvider.addBook(book);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Book added successfully!')),
          );
        } else {
          await bookProvider.updateBook(book);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Book updated successfully!')),
          );
        }

        Navigator.pop(context);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving book: $e'),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  Future<void> _deleteBook(BookProvider bookProvider) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Book'),
        content: const Text('Are you sure you want to delete this book?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && widget.book != null) {
      setState(() => _isLoading = true);

      try {
        await bookProvider.deleteBook(widget.book!);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Book deleted successfully!')),
        );
        Navigator.pop(context);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting book: $e')),
        );
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }
}