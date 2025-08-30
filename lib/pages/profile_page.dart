import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  final String username;
  final String email;

  const ProfilePage({
    super.key,
    required this.username,
    required this.email,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 2; // posisi Account
  final Color primaryRed = const Color(0xFFbf2b2b); // merah custom

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacementNamed(context, "/home");
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, "/news");
    } else if (index == 2) {
      // sudah di profile
    }
  }

  void _onMenuSelected(String value) {
    if (value == "logout") {
      Navigator.pushReplacementNamed(context, "/login");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ✅ AppBar
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: true,
        backgroundColor: primaryRed,
        title: const Text(
          "About Me",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white), // semua icon putih
        actions: [
          PopupMenuButton<String>(
            onSelected: _onMenuSelected,
            icon: const Icon(Icons.more_vert, color: Colors.white),
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem<String>(
                  value: "logout",
                  child: Row(
                    children: [
                      Icon(Icons.logout, color: Color(0xFFbf2b2b)),
                      SizedBox(width: 8),
                      Text("Logout"),
                    ],
                  ),
                ),
              ];
            },
          )
        ],
      ),

      // ✅ Body
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Foto Profil
            CircleAvatar(
              radius: 60,
              backgroundImage: const AssetImage("assets/image/profile.png"),
              backgroundColor: Colors.grey[200],
            ),
            const SizedBox(height: 16),

            // Nama
            Text(
              widget.username,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Email
            Text(
              widget.email,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 20),

            // ✅ Card About Me
            Card(
              color: primaryRed, // merah custom
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tentang Saya
                    const Text(
                      "About Me",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white, // putih
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Hello, my name is Muhamad Isa Daud, I am a student of "
                      "SMK-IT Assyifa Boarding School majoring in RPL. I enjoy "
                      "working in a team, am used to independent learning, "
                      "and always open to criticism for improvement.",
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: Colors.white, // putih
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 20),
                    Divider(color: Colors.white.withOpacity(0.5)),

                    _contactItem(Icons.email, widget.email),
                    Divider(color: Colors.white.withOpacity(0.5)),
                    _contactItem(Icons.phone, "+62 812-3456-7890"),
                    Divider(color: Colors.white.withOpacity(0.5)),
                    _contactItem(Icons.location_on, "Subang, Indonesia"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // ✅ BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: primaryRed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: "News",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Account",
          ),
        ],
      ),
    );
  }
  // widget kecil untuk kontak
  Widget _contactItem(IconData icon, String text) {
  return Row(
    children: [
      Icon(icon, color: Colors.white), // icon putih
      const SizedBox(width: 12),
      Expanded(
        child: Text(
          text,
          style: const TextStyle(fontSize: 14, color: Colors.white), // teks putih
        ),
      ),
    ],
  );
}
}
