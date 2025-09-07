import 'package:flutter/material.dart';
// Importez vos nouvelles pages pour la navigation
import 'package:medical_flutter/notification.dart';
import 'package:medical_flutter/chat.dart';
import 'package:medical_flutter/profile.dart';
import 'package:medical_flutter/calendrier.dart'; // <--- IMPORTEZ LA PAGE DE CHAT// <--- IMPORTEZ LA PAGE DE CALENDRIER

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 80,
        leadingWidth: 70,
        leading: const Padding(
          padding: EdgeInsets.only(left: 16.0),
          child: CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage('assets/profile.jpg'),
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, WelcomeBack',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            Text(
              'John Doe',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined,
                color: Colors.grey, size: 28),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const NotificationPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined,
                color: Colors.grey, size: 28),
            onPressed: () {
              // Action pour l'icône des paramètres
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Search Bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue[50], // A light blue background
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search...',
                    hintStyle: TextStyle(color: Colors.grey[600]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                    suffixIcon: Icon(Icons.tune,
                        color: Colors.grey[600]), // Filter icon
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16.0),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Date Selector
              SizedBox(
                height: 90, // Height for the date cards
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildDateCard('9', 'MON', false),
                    _buildDateCard('10', 'TUE', false),
                    _buildDateCard('11', 'WED', true), // Highlighted
                    _buildDateCard('12', 'THU', false),
                    _buildDateCard('13', 'FRI', false),
                    _buildDateCard('14', 'SAT', false),
                    // Add more dates as needed
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Appointment Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50], // Light blue background
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '11 Wednesday - Today',
                      style: TextStyle(
                        color: Colors.blue[700],
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('9 AM',
                                style: TextStyle(
                                    color: Colors.grey, fontSize: 12)),
                            SizedBox(height: 8),
                            Text('10 AM',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14)),
                            SizedBox(height: 8),
                            Text('11 AM',
                                style: TextStyle(
                                    color: Colors.grey, fontSize: 12)),
                            SizedBox(height: 8),
                            Text('12 AM',
                                style: TextStyle(
                                    color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.blue[700],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Dr. Olivia Turner, M.D.',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.check_circle_outline,
                                            color:
                                                Colors.white.withOpacity(0.8),
                                            size: 18),
                                        const SizedBox(width: 4),
                                        Icon(Icons.close,
                                            color:
                                                Colors.white.withOpacity(0.8),
                                            size: 18),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Treatment and prevention of skin and photodermatitis.',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Doctor List
              _buildDoctorCard(
                imagePath:
                    'assets/doctor1.jpg', // Replace with your image asset
                name: 'Dr. Olivia Turner, M.D.',
                specialty: 'Dermato-Endocrinology',
                rating: 5.0,
                reviews: 60,
              ),
              const SizedBox(height: 12),
              _buildDoctorCard(
                imagePath:
                    'assets/doctor3.jpg', // Replace with your image asset
                name: 'Dr. Alexander Bennett, Ph.D.',
                specialty: 'Dermato-Genetics',
                rating: 4.5,
                reviews: 40,
              ),
              const SizedBox(height: 12),
              _buildDoctorCard(
                imagePath:
                    'assets/doctor2.jpg', // Replace with your image asset
                name: 'Dr. Sophia Martinez, Ph.D.',
                specialty: 'Cosmetic Bioengineering',
                rating: 5.0,
                reviews: 150,
              ),
              const SizedBox(height: 12),
              _buildDoctorCard(
                imagePath:
                    'assets/doctor4.jpg', // Replace with your image asset
                name: 'Dr. Michael Davidson, M.D.',
                specialty: 'Nano-Dermatology',
                rating: 4.8,
                reviews: 90,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, -5), // changes position of shadow
            ),
          ],
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: BottomNavigationBar(
            // currentIndex est laissé à 0 pour que l'onglet Home reste sélectionné
            // visuellement par défaut sur cette page. Si vous voulez qu'il change
            // quand vous naviguez, il faudrait une gestion plus complexe de l'état.
            // Force l'onglet "Home" à être sélectionné sur cette page
            currentIndex: 0,
            onTap: (index) {
              // Naviguer vers la page correspondante
              switch (index) {
                case 0:
                  // If the user clicks on "Home" while already on HomePage,
                  // we do nothing or bring them back to the root of the stack.
                  // For now, we do nothing.
                  break;
                case 1: // Chat (Now navigates to ChatPage)
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ChatScreen()),
                  );
                  break;
                case 2: // Profile (Now navigates to ProfilePage)
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfileScreen()),
                  );
                  break;
                case 3: // Settings (Now navigates to SettingsPage)
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AllAppointmentScreen()),
                  );
                  break;
              }
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: Colors.blue[700],
            unselectedItemColor: Colors.grey,
            selectedLabelStyle: const TextStyle(fontSize: 12),
            unselectedLabelStyle: const TextStyle(fontSize: 12),
            items: [
              _buildBottomNavItem(Icons.home_filled, 'Home'),
              _buildBottomNavItem(Icons.chat_bubble_outline,
                  'Chat'), // This label will remain 'Chat' visually
              _buildBottomNavItem(Icons.person_outline, 'Profile'),
              _buildBottomNavItem(Icons.calendar_month_outlined, 'Calendar'),
            ],
          ),
        ),
      ),
    );
  }

  // J'ai retiré l'argument 'index' car il n'est plus nécessaire ici.
  BottomNavigationBarItem _buildBottomNavItem(IconData icon, String label) {
    return BottomNavigationBarItem(
      icon: Icon(icon, size: 28),
      label: label,
      activeIcon: Icon(icon,
          size: 28, color: Colors.blue[700]), // Ensure active color for icon
    );
  }

  // Ces méthodes restent dans HomePageState car elles sont utilisées par le body de HomePage
  Widget _buildDateCard(String dayNum, String dayName, bool isSelected) {
    return Container(
      width: 70, // Width of each date card
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue[700] : Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            dayNum,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.blue[700],
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            dayName,
            style: TextStyle(
              color:
                  isSelected ? Colors.white.withOpacity(0.8) : Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorCard({
    required String imagePath,
    required String name,
    required String specialty,
    required double rating,
    required int reviews,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50], // Light blue background
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage(imagePath), // Corrected line
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
                Text(
                  specialty,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.star_rounded,
                        color: Colors.yellow[700], size: 18),
                    Text(
                      rating.toString(),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.chat_bubble_outline,
                        color: Colors.grey, size: 16),
                    Text(
                      reviews.toString(),
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            children: [
              Icon(Icons.help_outline, color: Colors.grey[600], size: 24),
              const SizedBox(height: 8),
              Icon(Icons.favorite_border, color: Colors.grey[600], size: 24),
            ],
          ),
        ],
      ),
    );
  }
}
