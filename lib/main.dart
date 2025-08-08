import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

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
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          widget.title,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Semantics(
            label: 'User profile',
            hint: 'Opens user profile dialog',
            button: true,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _showProfileDialog(),
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  padding: EdgeInsets.all(16),
                  child: Icon(Icons.person, color: Colors.white),
                ),
              ),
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
                  colors: [Colors.deepPurple, Colors.purple],
                ),
              ),
              child: Center(
                child: Semantics(
                  label: 'Welcome banner',
                  child: Text(
                    'Welcome!',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Semantics(
                        label: 'Product image showing sample electronics item',
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              'https://picsum.photos/100/100',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey[200],
                                  child: Icon(Icons.image_not_supported,
                                      color: Colors.grey),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Semantics(
                              label: 'Product title',
                              child: Text(
                                'Sample Electronics Product',
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.w600),
                              ),
                            ),
                            SizedBox(height: 4),
                            Semantics(
                              label: 'Price 99 dollars and 99 cents',
                              child: Text(
                                'Price: \$99.99',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.green[700]),
                              ),
                            ),
                            SizedBox(height: 8),
                            Semantics(
                              label: 'Add to cart',
                              hint: 'Adds this product to your shopping cart',
                              button: true,
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () {
                                    _announceToScreenReader(
                                        'Product added to cart');
                                  },
                                  borderRadius: BorderRadius.circular(4),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.blue),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      'Add to Cart',
                                      style: TextStyle(
                                          color: Colors.blue,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Semantics(
                    label: 'Email address',
                    hint: 'Enter your email address for login',
                    child: TextField(
                      controller: _emailController,
                      focusNode: _emailFocusNode,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) {
                        FocusScope.of(context).requestFocus(_passwordFocusNode);
                      },
                      decoration: InputDecoration(
                        labelText: 'Email',
                        hintText: 'Enter your email address',
                        helperText: 'We will use this to send you updates',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.email),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Semantics(
                    label: 'Password',
                    hint: 'Enter your password, minimum 8 characters required',
                    child: TextField(
                      controller: _passwordController,
                      focusNode: _passwordFocusNode,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) {
                        _handleLogin();
                      },
                      decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        helperText: 'Minimum 8 characters required',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Semantics(
                          label: 'Login',
                          hint:
                              'Sign in to your account with email and password',
                          button: true,
                          child: ElevatedButton(
                            onPressed: _handleLogin,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              minimumSize: Size(double.infinity, 48),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              'Login',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Semantics(
                          label: 'Sign up',
                          hint: 'Create a new account',
                          button: true,
                          child: ElevatedButton(
                            onPressed: _handleSignUp,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              minimumSize: Size(double.infinity, 48),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              'Sign Up',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Semantics(
                    label: 'Product categories',
                    hint: 'Horizontally scrollable list of product categories',
                    child: Container(
                      height: 60,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildCategoryCard('Electronics', Colors.red),
                          _buildCategoryCard('Books', Colors.green),
                          _buildCategoryCard('Clothing', Colors.blue),
                          _buildCategoryCard('Home', Colors.orange),
                          _buildCategoryCard('Sports', Colors.purple),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Semantics(
                    label: 'More information',
                    hint:
                        'Get additional details about our products and services',
                    button: true,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          _announceToScreenReader('Loading more information');
                        },
                        borderRadius: BorderRadius.circular(4),
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                          child: Text(
                            'Click here for more info',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          _announceToScreenReader(_getNavigationAnnouncement(index));
        },
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            tooltip: 'Navigate to home screen',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
            tooltip: 'Search for products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
            tooltip: 'View favorite items',
          ),
        ],
      ),
    );
  }

  void _showProfileDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'User Profile',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              label: 'Username information',
              child: Row(
                children: [
                  Icon(Icons.person, color: Colors.grey[600]),
                  SizedBox(width: 8),
                  Text(
                    'Username: Guest',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Semantics(
              label: 'Account status',
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.grey[600]),
                  SizedBox(width: 8),
                  Text(
                    'Status: Not logged in',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Semantics(
            label: 'Close dialog',
            hint: 'Closes the user profile dialog',
            button: true,
            child: TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _announceToScreenReader('Profile dialog closed');
              },
              child: Text(
                'Close',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String category, Color color) {
    return Semantics(
      label: '$category category',
      hint: 'Browse $category products',
      button: true,
      child: Container(
        width: 80,
        height: 50,
        margin: EdgeInsets.only(right: 12),
        child: Material(
          color: color,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            onTap: () {
              _announceToScreenReader('Selected $category category');
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: EdgeInsets.all(8),
              child: Center(
                child: Text(
                  category.substring(0, 3).toUpperCase(),
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleLogin() {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _announceToScreenReader('Please fill in all fields to login');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill in all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _announceToScreenReader('Logging in, please wait');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Login functionality would be implemented here'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _handleSignUp() {
    _announceToScreenReader('Opening sign up form');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sign up functionality would be implemented here'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _announceToScreenReader(String message) {
    SemanticsService.announce(message, TextDirection.ltr);
  }

  String _getNavigationAnnouncement(int index) {
    switch (index) {
      case 0:
        return 'Home tab selected';
      case 1:
        return 'Search tab selected';
      case 2:
        return 'Favorites tab selected';
      default:
        return 'Tab selected';
    }
  }
}
