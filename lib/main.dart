import 'package:flutter/material.dart';

void main() {
  runApp(const ComicApp());
}

class ComicApp extends StatelessWidget {
  const ComicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AriqHisyam\'s Comic Books',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ComicListPage(),
    );
  }
}

class ComicListPage extends StatelessWidget {
  const ComicListPage({super.key});

  final List<Map<String, dynamic>> comics = const [
    {
      'title': 'Boku no Hero Academia',
      'category': 'Manga',
      'description':
          'Boku no Hero Academia adalah manga shōnen Jepang karya Kōhei Horikoshi yang menceritakan tentang Izuku Midoriya, seorang anak tanpa kekuatan di dunia di mana hampir semua orang memilikinya. Ia kemudian bertemu All Might dan mulai perjalanan menjadi pahlawan.',
      'color': Colors.amber
    },
    {
      'title': 'Jujutsu Kaisen',
      'category': 'Manga',
      'description':
          'Jujutsu Kaisen adalah manga shōnen Jepang karya Gege Akutami. Bercerita tentang Yūji Itadori yang terlibat dalam dunia kutukan setelah menelan salah satu jari Ryomen Sukuna. Manga ini terbit di Weekly Shōnen Jump sejak 2018 dan telah diadaptasi menjadi anime populer.',
      'color': Colors.blue
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("YourName's Comic Books"),
      ),
      body: ListView.builder(
        itemCount: comics.length,
        itemBuilder: (context, index) {
          final comic = comics[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: comic['color'],
            ),
            title: Text(
              comic['title'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ComicDetailPage(
                    title: comic['title'],
                    category: comic['category'],
                    description: comic['description'],
                    color: comic['color'],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ComicDetailPage extends StatelessWidget {
  final String title;
  final String category;
  final String description;
  final Color color;

  const ComicDetailPage({
    super.key,
    required this.title,
    required this.category,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: color,
        title: Text(title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: color,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              category,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              description,
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.justify,
            ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                ),
                child: const Text('KEMBALI'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}