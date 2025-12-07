import 'dart:io';
import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class SearchResult {
    final String imageUrl;

    SearchResult({
        required this.imageUrl,
    });
}

class SearchProvider with ChangeNotifier {
    List<SearchResult> _results = [];
    bool _isLoading = false;
    String _error = '';
    String? _selectedImagePath;
    String _searchQuery = '';

    List<SearchResult> get results => _results;
    bool get isLoading => _isLoading;
    String get error => _error;
    String? get selectedImagePath => _selectedImagePath;
    String get searchQuery => _searchQuery;

    static const String _baseUrl = 'http://localhost:3000';

    Future<void> searchByText(String query) async {
        _isLoading = true;
        _error = '';
        _searchQuery = query;
        notifyListeners();

        try {
            final response = await http.post(
                Uri.parse('$_baseUrl/search'),
                headers: {'Content-Type': 'application/json'},
                body: json.encode({'textQuery': query}),
            );

            if (response.statusCode == 201) {
                final data = json.decode(response.body);
                _results = (data['results'] as List).map((item) {
                    return SearchResult(
                        imageUrl: '$_baseUrl/image/$item',
                    );
                }).toList();
            } else {
                _error = 'Search failed: ${response.statusCode}';
                _results = [];
            }
        } catch (e) {
            _error = 'Network error: $e';
            _results = [];
        }

        _isLoading = false;
        notifyListeners();
    }

    Future<void> searchByImage(String imagePath) async {
        _isLoading = true;
        _error = '';
        _selectedImagePath = imagePath;
        notifyListeners();

        try {
            final uri = Uri.parse('$_baseUrl/search/upload');
            final request = http.MultipartRequest('POST', uri);

            final file = File(imagePath);
            final fileStream = http.ByteStream(file.openRead());
            final fileLength = await file.length();

            final multipartFile = http.MultipartFile(
                'file',
                fileStream,
                fileLength,
                filename: imagePath.split('/').last,
            );

            request.files.add(multipartFile);

            final streamedResponse = await request.send();
            final response = await http.Response.fromStream(streamedResponse);

            if (response.statusCode == 201) {
                final data = json.decode(response.body);
                _results = (data['results'] as List).map((item) {
                    return SearchResult(
                        imageUrl: '$_baseUrl/image/$item',
                    );
                }).toList();
            } else {
                _error = 'Image search failed: ${response.statusCode}';
                print(response.body);
                _results = [];
            }
        } catch (e) {
            _error = 'Image processing error: $e';
            _results = [];
        }

        _isLoading = false;
        notifyListeners();
    }

    void clearResults() {
        _results = [];
        _selectedImagePath = null;
        _searchQuery = '';
        notifyListeners();
    }
}