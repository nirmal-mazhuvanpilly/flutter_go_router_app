// features/home/pages/search_page.dart

import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  final String? query;

  const SearchPage({super.key, this.query});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search...',
            border: InputBorder.none,
            filled: false,
            hintStyle: TextStyle(
                color:
                    Theme.of(context).colorScheme.onSurface.withOpacity(0.5)),
          ),
          controller: TextEditingController(text: query),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(query != null ? 'Results for "$query"' : 'Start searching'),
          ],
        ),
      ),
    );
  }
}
