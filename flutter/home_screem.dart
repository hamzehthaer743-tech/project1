import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});



  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }
    void _IncrementCounter() {
      setState(() {

        _counter++;
      });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor:Colors.blueGrey,
        title: Text("My App"),
        centerTitle:true,
        actions: [Icon(Icons.insert_emoticon_sharp)],
      ),
      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:',
              style:TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            Text(
              'counter : $_counter',
              style: TextStyle(fontSize: 30),
            ),
          ],
        ),
      ),

      floatingActionButton: Row(
        children: [
      FloatingActionButton(
        onPressed: _decrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.minimize_outlined),
      ),

          FloatingActionButton(
            onPressed: _IncrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),

],
    ),
    );
  }
}