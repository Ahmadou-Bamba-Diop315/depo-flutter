import 'package:flutter/material.dart';
import 'student_info_page.dart';

class ProfileSelectionPage extends StatelessWidget {
  const ProfileSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B5EA8),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Inscription',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 10),

              const Text(
                "Choisissez Votre Profil",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0B5EA8),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Pour Vous Offrir Une Expérience\n"
                    "Personnalisée, Veuillez Nous Indiquer\n"
                    "Votre Profil",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.3,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 25),

              _ProfileCard(
                icon: Icons.school,
                title: "Étudiant (Travailleur)",
                description:
                "Je Recherche Une Formation, Une\n"
                    "Alternance, Un Emploi Étudiant Ou\n"
                    "Un Premier Emploi.",
                backgroundColor: const Color(0xFFF4F6E5),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const StudentInfoPage()),
                    );
                  },
              ),

              const SizedBox(height: 20),

              _ProfileCard(
                icon: Icons.business_center,
                title: "Recruteur (Structure)",
                description:
                "Je Souhaite Recruter Des Stagiaires,\n"
                    "Alternants, Ou Jeunes Diplômés Pour\n"
                    "Ma Structure.",
                backgroundColor: const Color(0xFFE6F6F6),
                onTap: () {},
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color backgroundColor;
  final VoidCallback onTap;

  const _ProfileCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.backgroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, size: 60, color: Colors.black),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 14),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Continuer",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                SizedBox(width: 6),
                Icon(Icons.arrow_forward, size: 18),
              ],
            )
          ],
        ),
      ),
    );
  }
}