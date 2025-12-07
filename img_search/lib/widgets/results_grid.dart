import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/search_provider.dart';

class ResultsGrid extends StatelessWidget {
    final List<SearchResult> results;

    const ResultsGrid({
        super.key,
        required this.results,
    });

    void _openImagePreview(BuildContext context, String imageUrl) {
        showDialog(
            context: context,
            builder: (context) {
                return Dialog(
                    backgroundColor: Colors.transparent,
                    insetPadding: const EdgeInsets.all(20),
                    child: Stack(
                        children: [
                            InteractiveViewer(
                                child: CachedNetworkImage(
                                    imageUrl: imageUrl,
                                    fit: BoxFit.contain,
                                    placeholder: (context, url) => Container(
                                        color: Colors.grey[200],
                                        child: const Center(child: CircularProgressIndicator()),
                                    ),
                                    errorWidget: (context, url, error) => Container(
                                        color: Colors.grey[200],
                                        child: const Icon(Icons.error),
                                    ),
                                ),
                            ),
                            Positioned(
                                top: 10,
                                right: 10,
                                child: IconButton(
                                    icon: const Icon(Icons.close, color: Colors.white, size: 30),
                                    onPressed: () => Navigator.of(context).pop(),
                                ),
                            )
                        ],
                    ),
                );
            }
        );
    }

    @override
    Widget build(BuildContext context) {
        return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                        'Found ${results.length} results',
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                        ),
                    ),
                ),
                Expanded(
                    child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.85,
                        ),
                        itemCount: results.length,
                        itemBuilder: (context, index) {
                            final result = results[index];
                            return Card(
                                elevation: 3,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                ),
                                child: InkWell(
                                    borderRadius: BorderRadius.circular(12),
                                    onTap: () => _openImagePreview(context, result.imageUrl),
                                    child: Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                                Expanded(
                                                    child: ClipRRect(
                                                        borderRadius: BorderRadius.circular(8),
                                                        child: CachedNetworkImage(
                                                            imageUrl: result.imageUrl,
                                                            width: double.infinity,
                                                            fit: BoxFit.cover,
                                                            placeholder: (context, url) => Container(
                                                                color: Colors.grey[200],
                                                                child: const Center(
                                                                    child: CircularProgressIndicator(),
                                                                ),
                                                            ),
                                                            errorWidget: (context, url, error) => Container(
                                                                color: Colors.grey[200],
                                                                child: const Icon(Icons.error),
                                                            )
                                                        ),
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ),
                                ),
                            );
                        }
                    ),
                ),
            ],
        );
    }
}