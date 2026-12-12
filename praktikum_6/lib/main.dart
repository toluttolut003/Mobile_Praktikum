import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}


final List<Map<String,String>> travelData = [
  {
    'title': 'Raja Ampat',
    'image': 'https://upload.wikimedia.org/wikipedia/commons/8/88/Raja_Ampat%2C_Mutiara_Indah_di_Timur_Indonesia.jpg?utm_source=id.wikipedia.org&utm_campaign=index&utm_content=original',
    'detail': 'Kepulauan Raja Ampat adalah gugusan kepulauan yang berlokasi di barat bagian Semenanjung Kepala Burung Pulau Papua. Secara administrasi, gugusan ini berada di bawah Kabupaten Raja Ampat dan Kota Sorong, Provinsi Papua Barat Daya.'
  },
  {
    'title': 'Bromo',
    'image': 'https://b581640.assetcdn.net/581640/wp-content/uploads/2025/06/7f301e6f6c1d724b7ad0220aa00af268.jpeg?lossy=1&strip=1&webp=1',
    'detail': 'Gunung Bromo atau dalam bahasa Tengger dieja "Brama", juga disebut Kaldera Tengger, adalah sebuah gunung berapi aktif di Jawa Timur, Indonesia.'
  },
  {
    'title': 'Danau Toba',
    'image': 'https://upload.wikimedia.org/wikipedia/commons/c/c4/Lake_Toba_and_the_surrounding_hills.jpg?utm_source=id.wikipedia.org&utm_campaign=index&utm_content=original',
    'detail': 'Danau Toba adalah sebuah danau alami berukuran besar di Sumatera Utara dan Indonesia. Danau ini merupakan kaldera raksasa dari gunung berapi super Toba.'
  },
  {
    'title': 'Borobudur',
    'image': 'https://res.klook.com/image/upload/w_750,h_469,c_fill,q_85/activities/gbfsqlhsjvyoataiox4c.jpg',
    'detail': 'Candi Borobudur adalah candi Buddha Mahayana terbesar di dunia yang terletak di Kabupaten Magelang, Jawa Tengah, Indonesia, dan ditetapkan sebagai Situs Warisan Dunia UNESCO sejak 1991.'
  },
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Katalog Wisata',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openDetail(BuildContext context, Map item){
    Navigator.push(
      context, 
      MaterialPageRoute(
        builder: (context) => DetailPage(item: item),
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Katalog Wisata'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'List View'),
              Tab(icon: Icon(Icons.grid_on), text: 'Grid View'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            buildListView(context),
            buildGridView(context),
          ],
        ),
      ),
    );
  }

  Widget buildListView(BuildContext content) {
    return ListView.builder(
      itemCount: travelData.length,
      itemBuilder: (context, index) {
        final item = travelData[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: ListTile(
            leading: Image.network(
              item['image']!,
              width: 100,
              fit: BoxFit.cover,
            ),
            title: Text(item['title']!),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _openDetail(context,item),
          ),
        );
      },
    );
  }

  Widget buildGridView(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: travelData.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final item = travelData[index];
        return InkWell(
          onTap: () => _openDetail(context, item),
          child: Card(
            elevation: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Image.network(
                    item['image']!,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    item['title']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          )
        );
      },
    );
  }
}

class DetailPage extends StatelessWidget {
  final Map item;

  const DetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item['title']!),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.network(
            item['image']!,
            height: 240,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          Text(
            item['title']!,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 7),
          Text(
            item['detail']!,
            textAlign: TextAlign.left,
          )
        ],
      ),
    );
  }
}