import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String itemTitle;
  final String itemDesc;

  const DetailPage({super.key, required this.itemTitle, required this.itemDesc});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(itemTitle),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ini adalah halaman detail untuk:',
              style: TextStyle(fontSize: 20), // matches titleLarge fallback if needed
            ),
            const SizedBox(height: 16),
            Text(
              itemTitle,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            Text(
              itemDesc,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  ),
            ),
          ],
        ),
      ),
    );
  }
}