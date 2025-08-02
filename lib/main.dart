import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue.shade400,
          title: Text(
            'My App Bar',
            style: TextStyle(color: Colors.white),
          ),
          leading: Icon(
            Icons.menu,
            color: Colors.white,
          ),
          actions: [
            IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.favorite,
                  color: Colors.white,
                )),
            IconButton(
                onPressed: () {},
                icon: Icon(Icons.settings, color: Colors.white)),
          ],
        ),
        body: MyButton(),
      ),
    );
  }
}

class MyButton extends StatelessWidget {
  const MyButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Button Pressed!'),
              duration: Duration(seconds: 5),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          side: BorderSide(
            color: Colors.black,
            width: 2,
          ),
        ),
        child: Text('Button'));
  }
}

class MyStack extends StatelessWidget {
  const MyStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          width: 300,
          height: 300,
          color: Colors.deepPurple,
        ),
        Container(
          width: 200,
          height: 200,
          color: Colors.deepPurple.shade300,
        ),
        Container(
          width: 100,
          height: 100,
          color: Colors.deepPurple.shade100,
        )
      ],
    );
  }
}

class MyGridView extends StatelessWidget {
  const MyGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        itemCount: 64,
        gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
        itemBuilder: (context, index) {
          return Container(
            color: Colors.deepPurple,
            margin: EdgeInsets.all(8),
          );
        });
  }
}

class MyListViewBuilder extends StatelessWidget {
  const MyListViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 20,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text('Item $index', style: TextStyle(fontSize: 24)),
          );
        });
  }
}

class MyListView extends StatelessWidget {
  const MyListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          height: 200,
          color: Colors.deepPurple.shade100,
        ),
        Container(
          height: 200,
          color: Colors.deepPurple.shade200,
        ),
        Container(
          height: 200,
          color: Colors.deepPurple.shade300,
        ),
        Container(
          height: 200,
          color: Colors.deepPurple.shade400,
        ),
        Container(
          height: 200,
          color: Colors.deepPurple.shade500,
        ),
      ],
    );
  }
}
