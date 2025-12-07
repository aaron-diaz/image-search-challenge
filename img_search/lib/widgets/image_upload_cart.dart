import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ImageUploadCard extends StatelessWidget {
    final Function(String) onImageSelected;

    const ImageUploadCard({
        super.key,
        required this.onImageSelected,
    });

    Future<void> _pickImage(BuildContext context) async {
        final picker = ImagePicker();
        final pickedFile = await picker.pickImage(source: ImageSource.gallery);

        if (pickedFile != null) {
            onImageSelected(pickedFile.path);
        }
    }

    Future<void> _takePhoto(BuildContext context) async {
        final picker = ImagePicker();
        final pickedFile = await picker.pickImage(source: ImageSource.camera);

        if (pickedFile != null) {
            onImageSelected(pickedFile.path);
        }
    }

    @override
    Widget build(BuildContext context) {
        return Card(
            elevation: 2,
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Row(
                            children: [
                                Icon(Icons.photo_library, color: Colors.blue[700], size: 24),
                                const SizedBox(width: 12),
                                const Text(
                                    'Image Search',
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                    ),
                                ),
                            ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                            'Upload an image to find similar ones',
                            style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                            ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                                Expanded(
                                    child: OutlinedButton.icon(
                                        icon: const Icon(Icons.photo, size: 20),
                                        label: const Text('Gallery'),
                                        style: OutlinedButton.styleFrom(
                                            padding: const EdgeInsets.symmetric(vertical: 14),
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(12),
                                            ),
                                        ),
                                        onPressed: () => _pickImage(context),
                                    ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                    child: OutlinedButton.icon(
                                        icon: const Icon(Icons.camera_alt, size: 20),
                                        label: const Text('Camera'),
                                        style: OutlinedButton.styleFrom(
                                            padding: const EdgeInsets.symmetric(vertical: 14),
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(12),
                                            ),
                                        ),
                                        onPressed: () => _takePhoto(context),
                                    ),
                                ),
                            ],
                        )
                    ],
                ),
            ),
        );
    }
}