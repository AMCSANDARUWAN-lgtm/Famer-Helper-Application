import 'package:flutter/material.dart';
import 'form.dart';

class FertilizerSubsidyPage extends StatelessWidget {
  const FertilizerSubsidyPage({super.key});

  void _navigateToFormPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FertilizerFormPage()),
    );
  }

  final List<Map<String, String>> fertilizers = const [
    {
      'image': 'assets/urea.jpg',
      'name': 'Urea',
      'price': 'Rs. 15,000',
      'usage': '50kg per hectare',
    },
    {
      'image': 'assets/ERP.png',
      'name': 'ERP',
      'price': 'Rs. 12,500',
      'usage': '15kg per hectacre',
    },
    {
      'image': 'assets/compost.jpg',
      'name': 'Compost',
      'price': 'Rs. 6,000',
      'usage': '25kg per hectacre',
    },
    {
      'image': 'assets/zincs.png',
      'name': 'Zinc(So4)',
      'price': 'Rs.18,000',
      'usage': '3kg per acre',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Fertilizer Subsidy'),
        backgroundColor: Colors.green.withOpacity(0.8),
        elevation: 0,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/nb.png', fit: BoxFit.cover),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
            color: Colors.black.withOpacity(0.3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildIntroText(),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: () => _navigateToFormPage(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Apply via Form',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: GridView.builder(
                    itemCount: fertilizers.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 18,
                          mainAxisSpacing: 12,
                          childAspectRatio: 2.7 / 4,
                        ),
                    itemBuilder: (context, index) {
                      final fert = fertilizers[index];
                      return FertilizerCard(
                        image: fert['image']!,
                        name: fert['name']!,
                        price: fert['price']!,
                        usage: fert['usage']!,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntroText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Fertilizer Subsidy in Sri Lanka',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'The Government supports paddy farmers through fertilizer subsidies This program provides vouchers or direct aid to reduce fertilizer costs and enhance crop yields In addition, this program can assign you a specific date and time to collect your fertilizer, helping to avoid delays or crowding and ensuring a smooth, organized process',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}

class FertilizerCard extends StatelessWidget {
  final String image;
  final String name;
  final String price;
  final String usage;

  const FertilizerCard({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.usage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withOpacity(0.95),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              image,
              height: 125,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(
            price,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            usage,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
