import 'package:flutter/material.dart';
import 'package:medical_flutter/payement.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Appointments UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: AllAppointmentScreen(),
    );
  }
}

class AllAppointmentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            // Handle back button press
          },
        ),
        title: Text(
          'All Appointment',
          style: TextStyle(
              color: Colors.blue.shade700, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAppointmentFilterButton('Complete', true),
                _buildAppointmentFilterButton('Upcoming', false),
                _buildAppointmentFilterButton('Cancelled', false),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16.0),
              children: [
                _buildDoctorAppointmentCard(
                  context,
                  doctorName: 'Dr. Olivia Turner, M.D.',
                  specialty: 'Dermato-Endocrinology',
                  rating: 5,
                  imageUrl: 'assets/doctor2.jpg', // Replace with actual image
                ),
                SizedBox(height: 16),
                _buildDoctorAppointmentCard(
                  context,
                  doctorName: 'Dr. Alexander Bennett, Ph.D.',
                  specialty: 'Dermato-Genetics',
                  rating: 4,
                  imageUrl: 'assets/doctor3.jpg', // Replace with actual image
                ),
                SizedBox(height: 16),
                _buildDoctorAppointmentCard(
                  context,
                  doctorName: 'Dr. Sophia Martinez, Ph.D.',
                  specialty: 'Cosmetic Bioengineering',
                  rating: 5,
                  imageUrl: 'assets/doctor1.jpg', // Replace with actual image
                ),
                SizedBox(height: 16),
                // Add more cards as needed
                _buildDoctorAppointmentCard(
                  context,
                  doctorName: 'Dr. Olivia Turner, M.D.',
                  specialty: 'Dermato-Endocrinology',
                  rating: 5,
                  imageUrl: 'assets/doctor4.jpg', // Replace with actual image
                ),
              ],
            ),
          ),
          _buildBottomNavigationBar(),
        ],
      ),
    );
  }

  Widget _buildAppointmentFilterButton(String text, bool isSelected) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: ElevatedButton(
          onPressed: () {
            // Handle filter button press
          },
          style: ElevatedButton.styleFrom(
            backgroundColor:
                isSelected ? Colors.blue.shade700 : Colors.blue.shade100,
            foregroundColor: isSelected ? Colors.white : Colors.blue.shade700,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: EdgeInsets.symmetric(vertical: 10),
          ),
          child: Text(text),
        ),
      ),
    );
  }

  Widget _buildDoctorAppointmentCard(
    BuildContext context, {
    required String doctorName,
    required String specialty,
    required int rating,
    required String imageUrl,
  }) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(imageUrl),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctorName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      specialty,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.orange, size: 20),
                        SizedBox(width: 4),
                        Text(
                          rating.toString(),
                          style: TextStyle(color: Colors.black87, fontSize: 14),
                        ),
                        SizedBox(width: 12),
                        Icon(Icons.favorite_border,
                            color: Colors.blue, size: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => PaymentMethodScreen()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.blue.shade700,
                    side: BorderSide(color: Colors.blue.shade700),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Re-Book', style: TextStyle(fontSize: 16)),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // Handle Add Review action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Add Review', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade700,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      padding: EdgeInsets.symmetric(vertical: 15.0),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.home, color: Colors.white, size: 28),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.chat_bubble, color: Colors.white, size: 28),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.person, color: Colors.white, size: 28),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.calendar_today, color: Colors.white, size: 28),
            ],
          ),
        ],
      ),
    );
  }
}
