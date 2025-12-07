import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../providers/search_provider.dart';
import '../widgets/search_bar.dart';
import '../widgets/results_grid.dart';
import '../widgets/image_upload_cart.dart';

class SearchScreen extends StatelessWidget {
    const SearchScreen({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: const Text(
                    'Image Explorer',
                    style: TextStyle(
                        fontSize: 20,
                        letterSpacing: 0.5,
                        fontWeight: FontWeight.w600,
                    ),
                ),
                actions: [
                    IconButton(
                        icon: const Icon(Icons.science, size: 28),
                        onPressed: () => ()
                    ),
                ],
            ),
            body: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                        SearchBarWidget(
                            onSearch: (query) {
                                Provider.of<SearchProvider>(context, listen: false).searchByText(query);
                            },
                            onClear: () {
                                Provider.of<SearchProvider>(context, listen: false).clearResults();
                            },
                        ),
                        const SizedBox(height: 20),
                        ImageUploadCard(
                            onImageSelected: (imagePath) {
                                Provider.of<SearchProvider>(context, listen: false).searchByImage(imagePath);
                            }
                        ),
                        const SizedBox(height: 20),
                        Expanded(
                            child: Consumer<SearchProvider>(
                                builder: (context, provider, child) {
                                    if (provider.isLoading) {
                                        return const Center(
                                            child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                    CircularProgressIndicator(),
                                                    SizedBox(height: 16),
                                                ],
                                            )
                                        );
                                    }

                                    if (provider.error.isNotEmpty) {
                                        return Center(
                                            child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                    Icon(
                                                        Icons.error_outline,
                                                        color: Colors.red[400],
                                                        size: 64,
                                                    ),
                                                    const SizedBox(height: 16),
                                                    Text(
                                                        provider.error,
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            color: Colors.grey[700],
                                                            fontSize: 16,
                                                        )
                                                    )
                                                ],
                                            )
                                        );
                                    }

                                    if (provider.results.isEmpty) {
                                        return Center(
                                            child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                    Icon(
                                                        Icons.search_off,
                                                        color: Colors.grey[400],
                                                        size: 80,
                                                    ),
                                                    const SizedBox(height: 16),
                                                    Text(
                                                        'No results! Try something different',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            color: Colors.grey[600],
                                                            fontSize: 16,
                                                            height: 1.5,
                                                        ),
                                                    ),
                                                ],
                                            )
                                        );
                                    }

                                    return ResultsGrid(results: provider.results);
                                }
                            )
                        ),
                    ],
                ),
            ),
        );
    }
}