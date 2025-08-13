import 'package:flutter/material.dart';
import 'package:flutter_application_2/routing.dart';

void main() {
  runApp(const MaterialApp(home: HomeScreen()));
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama (Kirim Data)'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('Pergi ke Halaman Setail Buku'),
          onPressed: () {
            String bookTitle = "The Hobbit";
            String authorName = 
            "J.J.R. Tolkien";

            Navigator.push(context,
            MaterialPageRoute
            (builder: (context) => DetailScreen(
              title: bookTitle,
              author: authorName,
            ),
            
            ),
            );
          },
        ),
      ),
    );
  }
}
