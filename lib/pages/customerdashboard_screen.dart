import 'package:classwork_2/pages/home_screen.dart';
import 'package:classwork_2/pages/login_screen.dart'; 
import 'package:classwork_2/pages/message_screen.dart';
import 'package:classwork_2/pages/profile_screen.dart';
import 'package:classwork_2/pages/services_screen.dart';
import 'package:material_ui/material_ui.dart';

class CustomerdashboardScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<CustomerdashboardScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<CustomerdashboardScreen> {
  int _selectedIndex = 0;
  List<Widget> lstBottomScreen = [
    const HomeScreen(),
    const MessageScreen(),
    const ServicesScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFD3D6DD),
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Image.asset('assets/images/carebridge_logo.png', height: 40),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Messages'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Services',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
