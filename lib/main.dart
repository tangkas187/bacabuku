import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Aplikasi Perpustakaan',
    home: BookListScreen(),
  ));
}

class BookListScreen extends StatelessWidget {
  final List<Map<String, String>> books = [
    {
      'title': 'Algorithms to Live By: The Computer Science of Human Decisions',
      'author': 'Brian Christian',
      'description': 'In a dazzlingly interdisciplinary work, Brian Christian and Tom Griffiths show how algorithms developed for computers also untangle very human questions. They explain how to have better hunches and when to leave things to chance, how to deal with overwhelming choices and how best to connect with others. From finding a spouse to finding a parking spot, from organizing one’s inbox to peering into the future, Algorithms to Live By transforms the wisdom of computer science into strategies for human living.',
      'pdfUrl': 'https://pdfobject.com/pdf/sample.pdf'
    },
    {
      'title': 'Beginning Programming All-in-One Desk Reference for Dummies',
      'author': 'Wallace Wang',
      'description': 'Beginning Programming All In One Desk Reference For Dummies shows you how to decide what you want your program to do, turn your instructions into “machine language” that the computer understands, use programming best practices, explore the “how” and “why” of data structuring, and more. You’ll even get a look into various applications like database management, bioinformatics, computer security, and artificial intelligence. Soon you’ll realize that — wow! You’re a programmer!',
      'pdfUrl': 'https://pdfobject.com/pdf/sample.pdf'
    },
    {
      'title': 'Streamlit for Data Science',
      'author': 'Tyler Richards',
      'description': 'If you work with data in Python and are looking to create data apps that showcase ML models and make beautiful interactive visualizations, then this is the ideal book for you. Streamlit for Data Science, Second Edition, shows you how to create and deploy data apps quickly, all within Python. This helps you create prototypes in hours instead of days! Written by a prolific Streamlit user and senior data scientist at Snowflake, this fully updated second edition builds on the practical nature of the previous edition with exciting updates.',
      'pdfUrl': 'https://pdfobject.com/pdf/sample.pdf'
    },
    {
      'title': 'Eloquent JavaScript (4th Edition)',
      'author': 'Marijn Haverbeke',
      'description': 'Buku wajib bagi web developer. Membahas JavaScript dari dasar hingga asinkronus dan pembuatan game di browser.',
      'pdfUrl': 'https://eloquentjavascript.net/Eloquent_JavaScript_small.pdf'
    },
    {
      'title': 'Think Python: How to Think Like a Computer Scientist',
      'author': 'Allen B. Downey',
      'description': 'Buku pengantar pemrograman Python yang sangat direkomendasikan karena melatih pola pikir layaknya seorang software engineer.',
      'pdfUrl': 'https://greenteapress.com/thinkpython2/thinkpython2.pdf'
    },
    {
      'title': 'Pro Git',
      'author': 'Scott Chacon and Ben Straub',
      'description': 'Panduan resmi dan terlengkap untuk menguasai Git dan version control, sangat penting untuk kolaborasi tim IT di industri.',
      'pdfUrl': 'https://github.com/progit/progit2/releases/download/2.1.423/progit.pdf'
    },
    {
      'title': 'Competitive Programmer\'s Handbook',
      'author': 'Antti Laaksonen',
      'description': 'Buku sakti untuk mempersiapkan diri menghadapi kompetisi coding (CP) dan wawancara algoritma.',
      'pdfUrl': 'https://cses.fi/book/book.pdf'
    },
    {
      'title': 'Dive Into Deep Learning',
      'author': 'Aston Zhang et al.',
      'description': 'Buku interaktif yang membahas konsep deep learning, neural networks, dan implementasinya secara praktis dan modern.',
      'pdfUrl': 'https://d2l.ai/d2l-en.pdf'
    },
    {
      'title': 'Computer Science from the Bottom Up',
      'author': 'Ian Wienand',
      'description': 'Buku ini mengajarkan ilmu komputer dari level sistem operasi, compiler, dan memori untuk pemahaman fundamental yang kuat.',
      'pdfUrl': 'https://www.bottomupcs.com/csbu.pdf'
    },
    {
      'title': 'A Byte of Python',
      'author': 'Swaroop C. H.',
      'description': 'Buku legendaris untuk pemula yang ingin belajar bahasa pemrograman Python dari dasar dengan cara yang sangat simpel.',
      'pdfUrl': 'https://upload.wikimedia.org/wikipedia/commons/1/1a/A_Byte_of_Python.pdf'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Daftar Buku')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ListTile(
              title: Text(books[index]['title']!),
              subtitle: Text(books[index]['author']!),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookDetailScreen(
                      title: books[index]['title']!,
                      author: books[index]['author']!,
                      description: books[index]['description']!,
                      pdfUrl: books[index]['pdfUrl']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String description;
  final String pdfUrl;

  BookDetailScreen({
    required this.title,
    required this.author,
    required this.description,
    required this.pdfUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: $title', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Author: $author', style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
            SizedBox(height: 12),
            Text('Description:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(description, style: TextStyle(fontSize: 16)),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Back'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReadingBookFile(
                          title: title,
                          pdfUrl: pdfUrl,
                        ),
                      ),
                    );
                  },
                  child: Text('Read the book'),
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatelessWidget {
  final String title;
  final String pdfUrl;

  ReadingBookFile({required this.title, required this.pdfUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Membaca: $title'),
      ),
      body: SfPdfViewer.network(
        pdfUrl,
        canShowScrollHead: false,
        canShowScrollStatus: false,
      ),
    );
  }
}