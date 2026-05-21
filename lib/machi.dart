import 'package:flutter/material.dart';

class MachineryPage extends StatelessWidget {
  const MachineryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final machineryItems = [
      {
        'image': 'assets/me1.jpg',
        'title': 'Reaper / Reaper Binder',
        'desc': 'Powerful machine for ploughing and hauling.',
      },
      {
        'image': 'assets/me2.png',
        'title': 'Tractor',
        'desc': 'Efficient rice/wheat harvesting machine.',
      },
      {
        'image': 'assets/me3.jpg',
        'title': 'Cono Weeder',
        'desc': 'Essential for primary tillage.',
      },
      {
        'image': 'assets/me4.png',
        'title': 'Seeder',
        'desc': 'Automatic seed planting tool.',
      },
      {
        'image': 'assets/me5.jpg',
        'title': 'Sprayer',
        'desc': 'Used for pesticide and fertilizer spraying.',
      },
      {
        'image': 'assets/me6.jpg',
        'title': 'Thresher',
        'desc': 'Separates grain from harvested crop.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Machinery'),
        backgroundColor: const Color.fromARGB(255, 45, 149, 71),
        titleTextStyle: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset('assets/nb.png', fit: BoxFit.cover),
          ),

          // Grid content
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.builder(
              itemCount: machineryItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.7 / 4,
              ),
              itemBuilder: (context, index) {
                final item = machineryItems[index];
                return Card(
                  color: Colors.white.withOpacity(0.9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Image
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.asset(item['image']!, fit: BoxFit.cover),
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Title
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          item['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      // Description
                      SizedBox(
                        height: 36,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Text(
                            item['desc']!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color.fromARGB(255, 0, 0, 0),
                              height: 1.7,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Book Now button
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Booked ${item['title']}'),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2D9547),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Book Now',
                            style: TextStyle(fontSize: 13, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
