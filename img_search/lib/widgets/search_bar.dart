import 'package:flutter/material.dart';

class SearchBarWidget extends StatefulWidget {
    final Function(String) onSearch;
    final VoidCallback onClear;

    const SearchBarWidget({
        super.key,
        required this.onSearch,
        required this.onClear,
    });

    @override
    _SearchBarWidgetState createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
    final TextEditingController _controller = TextEditingController();
    bool _hasText = false;

    @override
    Widget build(BuildContext context) {
        return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
            ),
            child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                    children: [
                        Icon(Icons.search, color: Colors.blue[700], size: 24),
                        const SizedBox(width: 12),
                        Expanded(
                            child: TextField(
                                controller: _controller,
                                decoration: const InputDecoration(
                                    hintText: 'Search Images',
                                    border: InputBorder.none,
                                    hintStyle: TextStyle(color: Colors.grey),
                                ),
                                onChanged: (value) {
                                    setState(() {
                                        _hasText = value.isNotEmpty;
                                    });
                                },
                                onSubmitted: (value) {
                                    if (value.isNotEmpty) {
                                        widget.onSearch(value);
                                    }
                                },
                            ),
                        ),
                        if (_hasText)
                            IconButton(
                                icon: Icon(Icons.clear, color: Colors.grey[600], size: 20),
                                onPressed: () {
                                    _controller.clear();
                                    setState(() => _hasText = false);
                                    widget.onClear();
                                },
                            ),
                        const SizedBox(width: 8),
                        Container(
                            decoration: BoxDecoration(
                                color: Colors.blue[700],
                                borderRadius: BorderRadius.circular(20),
                            ),
                            child: IconButton(
                                icon: const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                                onPressed: () {
                                    if (_controller.text.isNotEmpty) {
                                        widget.onSearch(_controller.text);
                                    }
                                },
                            ),
                        ),
                    ],
                ),
            ),
        );
    }
}