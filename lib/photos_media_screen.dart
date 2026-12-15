
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class PhotosMediaScreen extends StatefulWidget {
  const PhotosMediaScreen({super.key});

  @override
  State<PhotosMediaScreen> createState() => _PhotosMediaScreenState();
}

class _PhotosMediaScreenState extends State<PhotosMediaScreen> {
  final ImagePicker picker = ImagePicker();
  final List<XFile> photos = [];

  Future<void> choosePhotos() async {
    try {
      final selected = await picker.pickMultiImage(
        imageQuality: 80,
        maxWidth: 1080,
      );

      if (!mounted || selected.isEmpty) return;

      setState(() {
        photos.addAll(selected);
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Photos select नहीं हो पाईं: $e')),
      );
    }
  }

  Widget photoItem(XFile photo) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: kIsWeb
          ? Image.network(
              photo.path,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
    const Icon(Icons.broken_image, color: Colors.white),
            )
          : Image.file(
              File(photo.path),
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
    const Icon(Icons.broken_image, color: Colors.white),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17132F),
      appBar: AppBar(
        title: const Text('Photos & Media'),
        backgroundColor: const Color(0xFF29204F),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Special Moments 💜',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Choose and view your favorite photos.',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: choosePhotos,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Choose Photos from Gallery'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7659F5),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'My Photos (${photos.length})',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: photos.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.photo_library_outlined,
                              size: 65,
                              color: Colors.white38,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'No photos selected yet',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: photos.length,
                        itemBuilder: (context, index) =>
                            photoItem(photos[index]),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
