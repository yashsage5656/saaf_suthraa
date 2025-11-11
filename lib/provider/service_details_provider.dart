import 'package:flutter/material.dart';

class Service {
  final String name;
  final String category;
  final String imageUrl;
  final double price;
  final double rating;
  final String description;
  final List<String> locations;
  final List<Map<String, String>> faqs;
  final List<Service> relatedServices;

  Service({
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.description,
    required this.locations,
    required this.faqs,
    required this.relatedServices,
  });
}

class ServiceDetailsProvider extends ChangeNotifier {
  late Service selectedService;

  ServiceDetailsProvider() {
    selectedService = Service(
      name: 'Bathroom Clean',
      category: 'Bathroom Clean',
      imageUrl: 'https://images.unsplash.com/photo-1589824783837-6169889fa20f?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=2070',
      price: 150.00,
      rating: 3.0,
      description:
      'Breathe clean air. We promptly replace filters, improving air quality and ensuring efficient circulation throughout your space.',
      locations: [
        'North Battleford, SK, Canada',
        'Ashland, KY, USA',
        'Southampton, UK'
      ],
      faqs: [
        {
          'question': 'How often should I clean my bathroom?',
          'answer':
          'It is recommended to clean your bathroom at least once a week to maintain hygiene and prevent buildup of bacteria.'
        },
        {
          'question': 'What are the best products for cleaning a toilet?',
          'answer':
          'Use disinfectant cleaners or eco-friendly toilet cleaning solutions for best results.'
        },
      ],
      relatedServices: [
        Service(
          name: 'Best Cleaning Services',
          category: 'Cleaning',
          imageUrl:
          'https://images.unsplash.com/photo-1758523670768-db86402d5faf?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1632',
          price: 16.60,
          rating: 3.0,
          description: '',
          locations: [],
          faqs: [],
          relatedServices: [],
        ),
        Service(
          name: 'Best Cleaning Services',
          category: 'Cleaning',
          imageUrl:
          'https://images.unsplash.com/photo-1585421514284-efb74c2b69ba?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1170',
          price: 16.60,
          rating: 3.0,
          description: '',
          locations: [],
          faqs: [],
          relatedServices: [],
        ),
      ],
    );
  }
}
