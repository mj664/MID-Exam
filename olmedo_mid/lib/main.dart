import 'package:flutter/material.dart';

void main() {
  runApp(GRCApp());
}

class GRCApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Global Reciprocal Colleges',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Splash Screen
class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MainPage()));
    });

    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.school, size: 100, color: Colors.white),
            SizedBox(height: 20),
            Text('Welcome to GRC', style: TextStyle(fontSize: 24, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

// Main Page with Bottom Navigation
class MainPage extends StatefulWidget {
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    ProfilePage(),
    CoursesPage(),
    GalleryPage(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.deepPurple,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.photo), label: 'Gallery'),
        ],
      ),
    );
  }
}

// Profile Page
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRTcg-UaZYl8QkVUGZOrzmAWy24YA5aBw4z4U-RwB1paSFs4CRaRwgxOrJUcjYv1YMiU0M&usqp=CAU'),
            ),
            SizedBox(height: 20),
            Text(
              'Global Reciprocal Colleges',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'College of CSS, EDUC, COA, CBAE',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 30),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mission', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(
                      'GRC is creating a culture for successful, socially responsible, morally upright skilled workers and highly competent professionals through values-based quality education.',
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Vision', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('A global community of excellent individuals with values.'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Courses Page
class CoursesPage extends StatelessWidget {
  final List<Map<String, String>> courses = [
    {
      'name': 'CCS',
      'logo': 'https://grc.edu.ph/wp-content/uploads/2023/03/grc-ccs-min-1.jpg',
      'mission': 'To produce globally competitive IT professionals.',
      'vision': 'Empowering innovation through technology.'
    },
    {
      'name': 'COE',
      'logo': 'https://grc.edu.ph/wp-content/uploads/2022/03/EDUC.jpg',
      'mission': 'To develop competent engineers for national development.',
      'vision': 'Engineering excellence for a better future.'
    },
    {
      'name': 'COA',
      'logo': 'https://grc.edu.ph/wp-content/uploads/2023/02/accountancy-1.5.-final-na-to-1.jpg',
      'mission': 'To nurture future accountants and auditors.',
      'vision': 'Integrity and precision in financial leadership.'
    },
    {
      'name': 'CBAE',
      'logo': 'https://grc.edu.ph/wp-content/uploads/2020/09/images.jpg',
      'mission': 'To cultivate business leaders with ethical values.',
      'vision': 'Driving business success with purpose.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Courses')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(
              'https://grc.edu.ph/wp-content/uploads/2020/08/LOGO_ORIGINAL-removebg-preview.png',
              height: 120,
            ),
            SizedBox(height: 20),
            Text(
              'Select a Course',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: courses.map((course) {
                return ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CourseDetailPage(course: course),
                      ),
                    );
                  },
                  child: Text(course['name']!),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// Course Detail Page
class CourseDetailPage extends StatelessWidget {
  final Map<String, String> course;

  CourseDetailPage({required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(course['name']!)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ClipOval(
              child: Image.network(
                course['logo']!,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 20),
            Text(
              course['name']!,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mission', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(course['mission']!),
                    SizedBox(height: 16),
                    Text('Vision', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(course['vision']!),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Gallery Page
class GalleryPage extends StatelessWidget {
  final List<String> imageUrls = [
    'https://grc.edu.ph/wp-content/uploads/2025/08/Graduation-2025-Ms-Heidi.jpeg',
    'https://grc.edu.ph/wp-content/uploads/2023/03/grc-ccs-min-1.jpg',
    'https://grc.edu.ph/wp-content/uploads/2020/09/images.jpg',
    'https://grc.edu.ph/wp-content/uploads/2024/05/418726168_742433734584369_3751672870079643009_n.jpg',
    'https://grc.edu.ph/wp-content/uploads/2023/04/322390239_538939431512110_9099803304513977967_n.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Gallery')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: imageUrls.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                imageUrls[index],
                fit: BoxFit.cover,
              ),
            );
          },
        ),
      ),
    );
  }
}
