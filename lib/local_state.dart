import "package:flutter/material.dart";

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      home: StateExample(),
    );
  }
}

class StateExample extends StatefulWidget{
  @override
  _StateExampleState createState() => _StateExampleState();
}

class _StateExampleState extends State<StateExample> {
  String _message = 'Hallo, Dunia!';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('State Lokal Simple'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(_message, style: TextStyle(fontSize: 24)),

            SizedBox(height: 16,),

            ElevatedButton(onPressed: () {
              setState(() {
                _message = 'Tombol Ditekan';
              });
            }, child: Text('Ubah Text')),
          ],
        ),
      ),
    );
  }
}