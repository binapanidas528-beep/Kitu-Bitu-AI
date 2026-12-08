
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePhotoScreen extends StatefulWidget {
  final String displayName;
  final String uniqueId;
  final Future<void> Function(XFile? photo) onContinue;

  const ProfilePhotoScreen({
    super.key,
    required this.displayName,
    required this.uniqueId,
    required this.onContinue,
  });

  @override
  State<ProfilePhotoScreen> createState() => _ProfilePhotoScreenState();
}

class _ProfilePhotoScreenState extends State<ProfilePhotoScreen> {
  XFile? selectedPhoto;
  bool isLoading = false;

  Future<void> choosePhoto() async {
    try {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1080,
      );

      if (photo != null && mounted) {
        setState(() => selectedPhoto = photo);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Photo select नहीं हो पाई: $e')),
      );
    }
  }

  Widget photoPreview() {
    if (selectedPhoto == null) {
      return const CircleAvatar(
        radius: 65,
        backgroundColor: Color(0xFF49366F),
        child: Icon(Icons.person, size: 75, color: Colors.white70),
      );
    }

    if (kIsWeb) {
      return CircleAvatar(
        radius: 65,
        backgroundImage: NetworkImage(selectedPhoto!.path),
      );
    }

    return CircleAvatar(
      radius: 65,
      backgroundImage: FileImage(File(selectedPhoto!.path)),
    );
  }

  Future<void> continueNext() async {
    if (isLoading) return;

    setState(() => isLoading = true);

    try {
      await widget.onContinue(selectedPhoto);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Something went wrong: $e')),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17132F),
      appBar: AppBar(
        title: const Text('Your Profile'),
        backgroundColor: const Color(0xFF29204F),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Make Your Profile Beautiful 💜',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Add a photo so people can recognize you.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 35),
                Center(child: photoPreview()),
                const SizedBox(height: 18),
                OutlinedButton.icon(
                  onPressed: isLoading ? null : choosePhoto,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Choose Photo'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFFAA98FF)),
                    padding: const EdgeInsets.all(15),
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Your Name',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    widget.displayName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Your KBA ID: ${widget.uniqueId}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: isLoading ? null : continueNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7659F5),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Continue'),
                ),
                TextButton(
                  onPressed: isLoading ? null : continueNext,
                  child: const Text(
                    'Skip for now',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
