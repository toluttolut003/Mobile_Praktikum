import 'package:flutter/material.dart';
import 'detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Navigasi Flutter',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> products = [
      'Laptop Pro',
      'Smartphone X',
      'Headphone Air',
      'Hp Bangsa',
    ];

    final List<String> descriptions = [
      'Laptop Mahal buatan Negeri dengan kualitas berkelas',
      'Teknologi Masa depan Buatan bangsa',
      'Dengerin Tanpa terganggu suara asing!',
      'Kualitas Asli dan tidak tipu tipu seperti Mobil esemka'
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          final description = descriptions[index];
          return ListTile(
            title: Text(product),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(itemTitle: product, itemDesc: description),
                ),
              );
            },
          );
        },
      ),
    );
  }
}