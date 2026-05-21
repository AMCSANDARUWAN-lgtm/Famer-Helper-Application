import 'package:flutter/material.dart';

class ChemicalsPage extends StatelessWidget {
  const ChemicalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final chemicalItems = [
      {
        'image': 'assets/che1.jpg',
        'title': 'Paddy Weed',
        'desc': 'A nitrogen-rich fertilizer for strong crop growth.',
      },
      {
        'image': 'assets/che2.png',
        'title': 'Butachlor',
        'desc': 'Improves drought resistance and root strength.',
      },
      {
        'image': 'assets/che3.png',
        'title': 'Strider',
        'desc': 'Balanced fertilizer for all stages of plant growth.',
      },
      {
        'image': 'assets/che4.jpg',
        'title': 'CARTEX-50',
        'desc': 'Enhances early root development.',
      },
      {
        'image': 'assets/che5.jpg',
        'title': 'Tricyclazole 75%',
        'desc': 'Protects against common insects and diseases.',
      },
      {
        'image': 'assets/che6.png',
        'title': 'MANCOSOB',
        'desc': 'Effective weed control for rice and corn fields.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chemicals'),
        backgroundColor: const Color.fromARGB(255, 45, 149, 71),
        titleTextStyle: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/nb.png', fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.builder(
              itemCount: chemicalItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.7 / 4,
              ),
              itemBuilder: (context, index) {
                final item = chemicalItems[index];
                return Card(
                  color: Colors.white.withOpacity(0.9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.asset(item['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      const SizedBox(height: 6),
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
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: ElevatedButton(
                          onPressed: () {
                            // Add ordering logic here
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2D9547),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Order Now',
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
