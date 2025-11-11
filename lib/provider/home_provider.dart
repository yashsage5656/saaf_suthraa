import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  final List<String> bannerImages = [
    'assets/images/sanibell-bv-530lZQXMKGw-unsplash.jpg',
    'assets/images/backbone-L4iRkKL5dng-unsplash.jpg',
  ];

  final List<Map<String, String>> categories = [
    {'title': 'Bathroom Cleaning', 'image': 'assets/images/backbone-L4iRkKL5dng-unsplash.jpg'},
    {'title': 'Home Cleaning', 'image': 'assets/images/carlos-masias-yg8zkwBS30Q-unsplash.jpg'},
  ];

  final List<Map<String, String>> bathroomServices = [
    {'title': 'Tile Cleaning', 'image': 'assets/images/christian-mackie-6BJu73-UJpg-unsplash.jpg'},
    {'title': 'Sink Cleaning', 'image': 'assets/images/lotus-design-n-print-g51F6-WYzyU-unsplash.jpg'},
  ];



}
