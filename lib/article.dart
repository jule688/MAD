import 'package:flutter/material.dart';
import 'my_data.dart';

class ArticlePage extends StatelessWidget {
  final MyData user;

  const ArticlePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {

    final List<MyArticle> articles = [
      MyArticle('Eating Healthy', 'Eating habits are important for health', 'John Tan'),
      MyArticle('Exercise Regularly', 'Exercising can be fun', 'Sarah Soh'),
      MyArticle('Checkup Now', 'Check your health at a nearest clinic', 'Gov'),

    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 237, 255),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Hello ${user.name},",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  final article = articles[index];

                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       ListTile(
  title: Text(
    article.title,
    style: const TextStyle(fontWeight: FontWeight.bold),
  ),
  subtitle: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(article.desc),
      const SizedBox(height: 4),
      Text(
        "By ${article.author}",
        style: const TextStyle(
          fontSize: 12,
          fontStyle: FontStyle.italic,
        ),
      ),
    ],
  ),
),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}