import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saafsuthraa/provider/service_details_provider.dart';
import 'package:saafsuthraa/screen/booking_screen.dart';
import 'package:saafsuthraa/widgets/common_app_bar.dart';

class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<ServiceDetailsProvider>(context).selectedService;

    return Scaffold(
      backgroundColor: const Color(0xFFF5FAFA),
      appBar: CommonAppBar(
        title: "Bathroom Clean",
      ),      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(service.imageUrl, fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),

            // Category and rating
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(service.category),
                  backgroundColor: const Color(0xFFB3D4FF),
                  labelStyle: const TextStyle(color: Color(0xFF1E88E5)),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber),
                    Text(service.rating.toString(),
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Name & Price
            Text(service.name,
                style:
                const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            Text(
              '₹${service.price.toStringAsFixed(2)}',
              style: const TextStyle(
                  color: Color(0xFF1E88E5),
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
            ),
            const SizedBox(height: 12),

            // Description
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(service.description),
            ),
            const SizedBox(height: 16),

            // Locations
            const Text('Available At',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: service.locations
                  .map((loc) => Chip(
                label: Text(loc),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ))
                  .toList(),
            ),
            const SizedBox(height: 20),

            // FAQs
            const Text('FAQs',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            ...service.faqs.map((faq) => Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              child: ExpansionTile(
                leading: const Icon(Icons.info, color: Color(0xFF1E88E5)),
                title: Text(faq['question']!),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(faq['answer']!),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 20),

            // Related Services
            const Text('Related Services',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            Column(
              children: service.relatedServices.map((related) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        related.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(related.name),
                    subtitle: Text('\$${related.price}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Chip(
                          label: Text(related.category),
                          backgroundColor: const Color(0xFFB3D4FF),
                          labelStyle:
                          const TextStyle(color: Color(0xFF1E88E5)),
                        ),
                        const SizedBox(width: 5),
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        Text(related.rating.toString()),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1E88E5),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            minimumSize: const Size(double.infinity, 50),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const BookingServiceScreen()),
            );
          },
          child: const Text(
            'Book Now',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
