import 'package:flutter/material.dart';
import 'package:flutter_application_2/page/beranda_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBFF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header Image
              Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage('https://png.pngtree.com/thumb_back/fh260/background/20250512/pngtree-blue-yellow-white-abstract-background-vector-image_17235402.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 120,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: const CircleAvatar(
                        radius: 55.0,
                        backgroundImage: AssetImage('assets/images/me.jpg'),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 65),
              const Text(
                "Ana Alfia Asma Usaadah",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF23395B)),
              ),
              const Text(
                "Android Software Engineer",
                style: TextStyle(fontSize: 15, color: Colors.blueAccent, letterSpacing: 1.2),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(color: Colors.blueAccent.withOpacity(0.1)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatColumn("Project", "19"),
                        Container(width: 1, height: 30, color: Colors.grey.shade200),
                        _buildStatColumn("Followers", "1750"),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),
              _infoCard(
                title: "Summary",
                content: BerandaPage.savedSummary,
                icon: Icons.person_outline_rounded,
                color: Colors.blue.shade50,
              ),

              _infoCard(
                title: "Experience",
                content: BerandaPage.savedExperience,
                icon: Icons.history_edu_rounded,
                color: Colors.white,
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard({required String title, required String content, required IconData icon, required Color color}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.blueAccent, size: 20),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          Text(content, style: const TextStyle(color: Colors.black87, height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String title, String count) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(count, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }
}