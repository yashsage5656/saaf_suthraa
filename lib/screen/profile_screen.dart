import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saafsuthraa/widgets/common_app_bar.dart';
import '../provider/profile_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5FAFA),
      appBar: CommonAppBar(
        showBackButton: false,
        title: "Profile",
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile card
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: NetworkImage(provider.imageUrl),
                      ),
                      Positioned(
                        bottom: -5,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E88E5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "Edit",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        provider.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Color(0xFF1E88E5),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        provider.phone,
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // General section
            sectionHeader("GENERAL"),
            profileTile(Icons.history, "Wallet History"),
            profileTile(Icons.favorite_border, "Favourite Services"),
            profileTile(Icons.person_outline, "Favourite Provider"),
            profileTile(Icons.star_border, "Rate Us"),
            profileTile(Icons.reviews_outlined, "My Reviews"),
            profileTile(Icons.call, "Contact Us"),

            const SizedBox(height: 20),
            sectionHeader("ABOUT APP"),
            profileTile(Icons.add_ic_call_outlined, "Helpline Number"),
            TextButton(
              onPressed: () {},
              child: Text(
                textAlign: TextAlign.center,
                "Logout",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                  fontSize:20
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFB3D4FF),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E88E5),
        ),
      ),
    );
  }

  Widget profileTile(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.black54),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
