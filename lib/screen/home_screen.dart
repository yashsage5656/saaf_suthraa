import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saafsuthraa/screen/notification_screen.dart';
import 'package:saafsuthraa/screen/service_details.dart';
import 'package:saafsuthraa/widgets/common_app_bar.dart';
import 'package:video_player/video_player.dart';
import '../provider/home_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
      Uri.parse('https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'),
    )
      ..initialize().then((_) {
        _controller
          ..setLooping(true)
          ..setVolume(0)
          ..play();
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildGrid({
    required List<Map<String, String>> items,
    required VoidCallback onServiceTap,
  }) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.1,
      ),
      itemBuilder: (context, i) => GestureDetector(
        onTap: onServiceTap, // ✅ Corrected
        child: _ServiceCard(
          title: items[i]['title'] ?? '',
          image: items[i]['image'] ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: CommonAppBar(
        showBackButton: false,
        title: "Home",
      ),      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Slider with icons
            Stack(
              children: [
                CarouselSlider(
                  options: CarouselOptions(
                    height: 180,
                    autoPlay: true,
                    enlargeCenterPage: true,
                    viewportFraction: 1.0,
                  ),
                  items: provider.bannerImages
                      .map(
                        (img) => ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        img,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  )
                      .toList(),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: _circleIconWidget(
                    child: Image.asset(
                      'assets/images/img.png', // Replace with your logo
                      width: 30,
                      height: 30,
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotificationScreen(),
                        ),
                      );
                    },
                    child: _circleIconWidget(
                      child: const Icon(
                        Icons.notifications_none,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // 🔹 Search Bar
            TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search Services',
                filled: true,
                fillColor: Colors.grey.shade300,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // 🔹 Category Grid
            _Section(
              title: 'New Category Launches',
              child: buildGrid(
                items: provider.categories,
                onServiceTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ServiceDetailScreen()),
                  );
                },
              ),
            ),

            // 🔹 Bathroom Services Grid
            _Section(
              title: 'Bathroom Clean Services',
              child: buildGrid(
                items: provider.bathroomServices,
                onServiceTap: () {
                  debugPrint('Bathroom Service tapped!');
                },
              ),
            ),

            // 🔹 Video Below Slider
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: _controller.value.isInitialized
                  ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              )
                  : Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    'assets/images/video_placeholder.webp',
                    fit: BoxFit.cover,
                  ),
                  const CircularProgressIndicator(),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // 🔹 Another Section Example
            _Section(
              title: 'Bathroom Cleaning',
              child: buildGrid(
                items: provider.bathroomServices,
                onServiceTap: () {
                  debugPrint('Bathroom Cleaning tapped!');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleIconWidget({required Widget child}) => Container(
    padding: const EdgeInsets.all(8),
    decoration: const BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
    ),
    child: child,
  );
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
      const SizedBox(height: 8),
      child,
      const SizedBox(height: 12),
    ],
  );
}

class _ServiceCard extends StatelessWidget {
  final String title, image;

  const _ServiceCard({required this.title, required this.image});

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(image, fit: BoxFit.cover),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    ),
  );
}
