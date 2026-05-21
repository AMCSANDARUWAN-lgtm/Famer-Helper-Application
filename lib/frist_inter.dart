import 'package:flutter/material.dart';
import 'package:myapp2/seeds.dart';
import 'package:myapp2/seeding.dart';
import 'package:myapp2/fretilizer_sub.dart';
import 'package:myapp2/machi.dart';
import 'package:myapp2/chemic.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {'title': 'Seeds', 'icon': Icons.spa},
      {'title': 'Seedling', 'icon': Icons.agriculture},
      {'title': 'Machinery', 'icon': Icons.precision_manufacturing},
      {'title': 'Chemicals', 'icon': Icons.science},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmer Services'),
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
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FertilizerSubsidyPage(),
                      ),
                    );
                  },
                  child: Card(
                    color: const Color.fromARGB(
                      255,
                      4,
                      62,
                      51,
                    ).withOpacity(0.8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 5,
                    child: const SizedBox(
                      width: double.infinity,
                      height: 120,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.grass, size: 60, color: Colors.white),
                            SizedBox(height: 10),
                            Text(
                              'Fertilizer Subsidy',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: services.map((service) {
                      return GestureDetector(
                        onTap: () {
                          final title = service['title'];
                          if (title == 'Seeds') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SeedsPage(),
                              ),
                            );
                          } else if (title == 'Seedling') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SeedingPage(),
                              ),
                            );
                          } else if (title == 'Machinery') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MachineryPage(),
                              ),
                            );
                          } else if (title == 'Chemicals') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ChemicalsPage(),
                              ),
                            );
                          }
                        },
                        child: Card(
                          color: const Color.fromARGB(
                            255,
                            22,
                            83,
                            48,
                          ).withOpacity(0.8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 5,
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  service['icon'] as IconData,
                                  size: 48,
                                  color: Colors.white,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  service['title'] as String,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
