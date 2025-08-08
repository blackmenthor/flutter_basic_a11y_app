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
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  bool _isLoggedIn = false;
  String _username = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(widget.title, style: TextStyle(color: Colors.lightBlue)),
        actions: [
          GestureDetector(
            onTap: () => _showProfileDialog(),
            child: Container(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.red, Colors.orange],
                ),
              ),
              child: Center(
                child: Text(
                  'Welcome!',
                  style: TextStyle(fontSize: 24, color: Colors.yellow),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        color: Colors.grey,
                        child: Image.network(
                          'https://picsum.photos/100/100',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(color: Colors.grey);
                          },
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Product Title', style: TextStyle(fontSize: 18)),
                            Text('Price: \$99.99', style: TextStyle(fontSize: 14)),
                            InkWell(
                              onTap: () {},
                              child: Text('Add to Cart', style: TextStyle(color: Colors.blue)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter your email',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Container(
                        width: 100,
                        height: 40,
                        color: Colors.blue,
                        child: Center(child: Text('Login', style: TextStyle(color: Colors.white))),
                      ),
                      SizedBox(width: 10),
                      Container(
                        width: 100,
                        height: 40,
                        color: Colors.green,
                        child: Center(child: Text('Sign Up', style: TextStyle(color: Colors.white))),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Container(
                    height: 50,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Container(width: 80, height: 50, color: Colors.red, margin: EdgeInsets.only(right: 10)),
                        Container(width: 80, height: 50, color: Colors.green, margin: EdgeInsets.only(right: 10)),
                        Container(width: 80, height: 50, color: Colors.blue, margin: EdgeInsets.only(right: 10)),
                        Container(width: 80, height: 50, color: Colors.yellow, margin: EdgeInsets.only(right: 10)),
                        Container(width: 80, height: 50, color: Colors.purple, margin: EdgeInsets.only(right: 10)),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Text('Click here for more info', style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Row(
        children: [
          Expanded(
            child: Container(
              height: 60,
              color: _selectedIndex == 0 ? Colors.blue : Colors.grey[300],
              child: Icon(Icons.home),
            ),
          ),
          Expanded(
            child: Container(
              height: 60,
              color: _selectedIndex == 1 ? Colors.blue : Colors.grey[300],
              child: Icon(Icons.search),
            ),
          ),
          Expanded(
            child: Container(
              height: 60,
              color: _selectedIndex == 2 ? Colors.blue : Colors.grey[300],
              child: Icon(Icons.favorite),
            ),
          ),
        ],
      ),
    );
  }

  void _showProfileDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('User Profile'),
              SizedBox(height: 10),
              Text('Username: Guest'),
              SizedBox(height: 10),
              Container(
                width: 80,
                height: 30,
                color: Colors.red,
                child: Center(child: Text('Close', style: TextStyle(color: Colors.white))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
