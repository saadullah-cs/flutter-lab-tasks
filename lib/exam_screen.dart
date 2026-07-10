import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart'; // Required for database upload

// ==========================================
// 1. DATA MODEL FOR DATA SCIENCE BOOKS
// ==========================================
class Book {
  final String title;
  final String price;
  final String imageUrl;
  final bool isDiscounted;

  Book({
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.isDiscounted,
  });
}

// ==========================================
// 2. MAIN HOME SCREEN (STATEFUL)
// ==========================================
class ExamHomeScreen extends StatefulWidget {
  const ExamHomeScreen({super.key});

  @override
  State<ExamHomeScreen> createState() => _ExamHomeScreenState();
}

class _ExamHomeScreenState extends State<ExamHomeScreen> {
  int wishlistCount = 0; // Tracks total items added to wishlist

  final List<Book> booksList = [
    Book(
      title: 'Data Science from Scratch',
      price: '\$45.00',
      imageUrl: 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?w=500',
      isDiscounted: true,
    ),
    Book(
      title: 'Python Machine Learning',
      price: '\$55.00',
      imageUrl: 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=500',
      isDiscounted: false,
    ),
    Book(
      title: 'Introduction to Probability',
      price: '\$39.99',
      imageUrl: 'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=500',
      isDiscounted: true,
    ),
    Book(
      title: 'Deep Learning with Dart',
      price: '\$65.00',
      imageUrl: 'https://images.unsplash.com/photo-1516116211223-5c359a36298a?w=500',
      isDiscounted: false,
    ),
  ];

  // Callback to update the counter in the app bar
  void updateWishlistCount(bool added) {
    setState(() {
      if (added) {
        wishlistCount++;
      } else {
        wishlistCount--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = screenWidth > 600 ? 3 : 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('DS Book Store'),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Center(
              child: Text(
                'Wishlist Items: $wishlistCount',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),

      // --- NEW DRAWER REQUIREMENT ---
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blueGrey[900]),
              child: const Text('Exam Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.add_box),
              title: const Text('Add Record'),
              onTap: () {
                Navigator.pop(context); // Close the drawer first
                // Route to the new form screen
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AddRecordScreen()));
              },
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: booksList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            final book = booksList[index];
            return BookGridItem(
              book: book,
              onWishlistChanged: updateWishlistCount,
            );
          },
        ),
      ),
    );
  }
}

// ==========================================
// 3. STANDALONE GRID ITEM WIDGET
// ==========================================
class BookGridItem extends StatefulWidget {
  final Book book;
  final Function(bool) onWishlistChanged;

  const BookGridItem({
    super.key,
    required this.book,
    required this.onWishlistChanged,
  });

  @override
  State<BookGridItem> createState() => _BookGridItemState();
}

class _BookGridItemState extends State<BookGridItem> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookDetailsScreen(book: widget.book),
          ),
        );
      },
      child: Card(
        elevation: 3,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Image.network(
                    widget.book.imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.book, size: 50, color: Colors.grey),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.book.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            widget.book.price,
                            style: TextStyle(color: Colors.teal[700], fontWeight: FontWeight.bold),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isFavorite = !isFavorite;
                              });
                              widget.onWishlistChanged(isFavorite);
                            },
                            child: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: isFavorite ? Colors.red : Colors.grey,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (widget.book.isDiscounted)
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Sale',
                    style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 4. BOOK DETAILS SCREEN
// ==========================================
class BookDetailsScreen extends StatelessWidget {
  final Book book;

  const BookDetailsScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(book.title),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              book.imageUrl,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Price: ${book.price}',
                    style: const TextStyle(fontSize: 20, color: Colors.teal, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 20),
                  const Text('Description:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text(
                    'This textbook provides a foundational approach to standard concepts inside data science workflows.',
                    style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 5. ADD RECORD SCREEN (EXAM REQUIREMENT)
// ==========================================
class AddRecordScreen extends StatefulWidget {
  const AddRecordScreen({super.key});

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  // Global key to identify the form and run validations
  final _formKey = GlobalKey<FormState>();

  // Controllers to grab the text typed by the user
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _sizeController = TextEditingController();

  // Boolean flag to control the loading spinner
  bool _isLoading = false;

  // Function that fires when submit is clicked
  Future<void> _submitToFirebase() async {
    // 1. Check if the form validation passes
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true; // Hide button, show spinner
      });

      try {
        // 2. Point to the root -> research_posts node in Firebase Realtime Database
        final databaseRef = FirebaseDatabase.instance.ref("research_posts");

        // 3. Push creates a unique random key automatically, then we set the data
        await databaseRef.push().set({
          "title": _titleController.text,
          "size": int.parse(_sizeController.text),
        });

        // 4. On success, clear the input boxes
        _titleController.clear();
        _sizeController.clear();

        // 5. Show a success toast message (check mounted so it doesn't crash if screen closed)
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Record successfully uploaded to Firebase!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        // Show error if network fails
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Upload failed: $e'), backgroundColor: Colors.red),
          );
        }
      } finally {
        // 6. Regardless of success or failure, turn off the loading spinner to restore button
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _sizeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Research Record'),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Title Field Requirement
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Research Title',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Research Title cannot be empty'; // Validation error
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Dataset Size Field Requirement
              TextFormField(
                controller: _sizeController,
                keyboardType: TextInputType.number, // Forces numeric keyboard
                decoration: const InputDecoration(
                  labelText: 'Dataset Size (Rows)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.format_list_numbered),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Dataset size is required';
                  }
                  final intValue = int.tryParse(value);
                  if (intValue == null) {
                    return 'Please enter numeric digits only'; // Validation error
                  }
                  if (intValue <= 100) {
                    return 'Size must be greater than 100'; // Validation error
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              // Button / Loading Spinner swap logic
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                onPressed: _submitToFirebase,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Submit Data', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}