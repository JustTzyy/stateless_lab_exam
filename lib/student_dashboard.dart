import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // ignore: avoid_print
              print('Logout clicked');
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileHeader(context),
              const SizedBox(height: 16),
              _buildInfoCard(context),
              const SizedBox(height: 16),
              const Text(
                'Subjects',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              _buildSubjectsList(),
              const SizedBox(height: 72),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // ignore: avoid_print
          print('Add Subject Clicked!');
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(
          radius: 32,
          backgroundImage: AssetImage('assets/images/Profile.jpg'),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Justin Digal',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text('ID: 546432'),
              Text('BSIT 3RD YEAR'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(BuildContext context) {
    return Card(
      child: Column(
        children: const [
          ListTile(
            leading: Icon(Icons.email_outlined),
            title: Text('JustinDigal@gmail.com'),
          ),
          Divider(height: 0),
          ListTile(
            leading: Icon(Icons.phone),
            title: Text('+63 912 345 6789'),
          ),
          Divider(height: 0),
          ListTile(
            leading: Icon(Icons.location_on_outlined),
            title: Text('123 Matina, Davao City, Philippines'),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectsList() {
    final subjects = <Map<String, String>>[
      {
        'title': 'Mobile App Development',
        'instructor': 'Mr. Smith',
        'schedule': 'Mon/Wed 10:00 - 11:30 AM',
      },
      {
        'title': 'Database Systems',
        'instructor': 'Mrs. Garcia',
        'schedule': 'Tue/Thu 1:00 - 2:30 PM',
      },
      {
        'title': 'Operating Systems',
        'instructor': 'Dr. Lee',
        'schedule': 'Fri 8:00 - 11:00 AM',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: subjects
          .map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s['title']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('Instructor: ${s['instructor']}'),
                      Text('Schedule: ${s['schedule']}'),
                    ],
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}


