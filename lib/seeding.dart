import 'package:flutter/material.dart';

class SeedingPage extends StatelessWidget {
  const SeedingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final seedItems = [
      {
        'image': 'assets/bw 272.jpg',
        'title': 'BW_272',
        'desc': 'Traditional Sri Lankan red rice variety.',
      },
      {
        'image': 'assets/ld253.jpg',
        'title': 'Lb253',
        'desc': 'Nutritious red rice known for medicinal value.',
      },
      {
        'image': 'assets/bg252a.jpg',
        'title': 'BG_252',
        'desc': 'High-yield hybrid corn for all seasons.',
      },
      {
        'image': 'assets/bg250a.jpg',
        'title': 'BG_250',
        'desc': 'Rich in protein, ideal for intercropping.',
      },
      {
        'image': 'assets/at309a.jpg',
        'title': 'AT309',
        'desc': 'Early-maturing variety with good resistance.',
      },
      {
        'image': 'assets/bg456.jpg',
        'title': 'BG456',
        'desc': 'Extraction and pollination.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Seeding'),
        backgroundColor: const Color.fromARGB(255, 45, 149, 71),
        titleTextStyle: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset('assets/nb.png', fit: BoxFit.cover),
          ),

          // Grid content
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: GridView.builder(
              itemCount: seedItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.6 / 4,
              ),
              itemBuilder: (context, index) {
                final item = seedItems[index];
                return Card(
                  color: Colors.white.withOpacity(0.92),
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
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 4,
                        ),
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

                      // Fixed space for description
                      SizedBox(
                        height: 36,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Text(
                            item['desc']!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                              height: 1.3,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Buy Now Button
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 6,
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            // Add payment action here
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2D9547),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Buy Now',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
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
