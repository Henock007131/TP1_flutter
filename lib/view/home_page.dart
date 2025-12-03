import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:l4_seance_2/view/login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
  final user = FirebaseAuth.instance.currentUser;

  return Scaffold(
    backgroundColor: const Color(0xFF101018),
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // ---- HEADER ----
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Bienvenue 👋",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),

                IconButton(
                  onPressed: () async {
                    await FirebaseAuth.instance.signOut();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  },
                  icon: const Icon(Icons.power_settings_new),
                  color: Colors.redAccent,
                  iconSize: 30,
                )
              ],
            ),

           

            const SizedBox(height: 35),

            // ---- CARD GLASS ----
           

            const SizedBox(height: 35),

            // ---- MENU ----
            Expanded(
              child: ListView(
                children: [
                  buildMenuTile(
                    icon: Icons.person_rounded,
                    title: "Profil",
                    gradient: [Colors.blue, Colors.cyan],
                    onTap: () {},
                  ),
                  buildMenuTile(
                    icon: Icons.settings,
                    title: "Paramètres",
                    gradient: [Colors.purple, Colors.deepPurpleAccent],
                    onTap: () {},
                  ),
                  buildMenuTile(
                    icon: Icons.support_agent,
                    title: "Support",
                    gradient: [Colors.greenAccent, Colors.tealAccent],
                    onTap: () {},
                  ),
                  buildMenuTile(
                    icon: Icons.info_outline,
                    title: "À propos",
                    gradient: [Colors.orangeAccent, Colors.redAccent],
                    onTap: () {},
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    ),
  );
}

// -------------------------------------------------------------
//                MENU TILE STYLE PREMIUM
// -------------------------------------------------------------
Widget buildMenuTile({
  required IconData icon,
  required String title,
  required List<Color> gradient,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            gradient[0].withOpacity(0.25),
            gradient[1].withOpacity(0.10),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: gradient[0].withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradient),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Icon(Icons.arrow_forward_ios,
              color: Colors.white.withOpacity(0.6), size: 18),
        ],
      ),
    ),
  );
}



}
