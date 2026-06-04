import 'package:flutter/material.dart';

class MeetDevelopersScreen extends StatelessWidget {
  const MeetDevelopersScreen({super.key});

  // PLACEHOLDER — vul hier de ontwikkelaars in wanneer bekend
  static const List<Map<String, String>> developers = [
    {
      'name': 'Ontwikkelaar 1',
      'role': 'Rol komt binnenkort',
      'quote': 'Quote komt binnenkort.',
      'image': '',
    },
    {
      'name': 'Ontwikkelaar 2',
      'role': 'Rol komt binnenkort',
      'quote': 'Quote komt binnenkort.',
      'image': '',
    },
    {
      'name': 'Ontwikkelaar 3',
      'role': 'Rol komt binnenkort',
      'quote': 'Quote komt binnenkort.',
      'image': '',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3A5757),
        title: const Text(
          'Ontmoet de ontwikkelaars',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF3A5757),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('💻', style: TextStyle(fontSize: 40)),
                  SizedBox(height: 12),
                  Text(
                    'De mensen achter de app',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Dit zijn de ontwikkelaars die de MAP app hebben gebouwd.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ...developers.map((dev) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: const Color(0xFF3A5757).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(32),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.person,
                          color: Color(0xFF3A5757),
                          size: 32,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dev['name']!,
                            style: const TextStyle(
                              color: Color(0xFF1A2E2E),
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            dev['role']!,
                            style: const TextStyle(
                              color: Color(0xFF6B8080),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '"${dev['quote']!}"',
                            style: const TextStyle(
                              color: Color(0xFF3A5757),
                              fontSize: 12,
                              fontStyle: FontStyle.italic,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}