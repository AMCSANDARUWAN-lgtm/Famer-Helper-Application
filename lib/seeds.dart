import 'package:flutter/material.dart';

class SeedsPage extends StatelessWidget {
  const SeedsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final seedItems = [
      {
        'image': 'assets/maa wi.jpg',
        'title': 'Maa Wi',
        'desc': 'A traditional red rice variety rich in nutrients.',
      },
      {
        'image': 'assets/bg252.jpg',
        'title': 'BG_252 rice',
        'desc': 'Red rice.',
      },
      {
        'image': 'assets/h10.jpg',
        'title': 'H10(Driy)',
        'desc': 'High-yield corn seeds suitable for all climates.',
      },
      {
        'image': 'assets/bg750.jpg',
        'title': 'BG_750',
        'desc': 'Protein-rich legume, ideal for rotation cropping.',
      },
      {
        'image': 'assets/bg250.jpg',
        'title': 'BG_250',
        'desc': 'Disease-resistant and fast-growing hybrid seeds.',
      },
      {
        'image': 'assets/62-355.jpg',
        'title': '62-355 Rice',
        'desc': 'Popular oilseed crop with excellent yield rate.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Seeds'),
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
              itemCount: seedItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.7 / 4,
              ),
              itemBuilder: (context, index) {
                final item = seedItems[index];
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

                      // Feature / Description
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

                      // Optional Button
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: ElevatedButton(
                          onPressed: () {
                            // Navigate or trigger action
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2D9547),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Buy Now',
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
