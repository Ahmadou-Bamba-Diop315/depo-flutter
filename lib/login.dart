import 'package:flutter/material.dart';

// 1. IMPORTEZ LA PAGE DE SÉLECTION DE PROFIL
// Assurez-vous d'avoir créé le fichier profile_selection.dart
import 'profile_selection.dart'; // ← AJOUTEZ CETTE LIGNE

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool rememberMe = false;
  bool hidePassword = true;

  // 2. AJOUTEZ DES CONTROLLERS POUR LES CHAMPS DE TEXTE
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Optionnel: Pré-remplir l'email pour le test
    _emailController.text = 'henry.petavin@gmail.com';
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // 3. FONCTION POUR GÉRER LA CONNEXION
  void _handleLogin() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    // Validation simple
    if (email.isEmpty || password.isEmpty) {
      _showMessage('Veuillez remplir tous les champs');
      return;
    }

    if (!_isValidEmail(email)) {
      _showMessage('Veuillez entrer une adresse email valide');
      return;
    }

    // 4. NAVIGATION VERS LA PAGE DE SÉLECTION DE PROFIL
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProfileSelectionPage(),
      ),
    );
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A5CA8),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 70),

            // ===== LOGO ARS (IMAGE) =====
            Column(
              children: [
                Image.asset(
                  'assets/images/ars_logo.png',
                  width: 200,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Connexion',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ===== PARTIE BLANCHE =====
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      'Entrez votre email et mot de passe pour\naccéder à votre compte.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ===== EMAIL =====
                  const Text('Adresse Email'),
                  const SizedBox(height: 6),
                  TextField(
                    // 5. AJOUTEZ LE CONTROLLER
                    controller: _emailController,
                    decoration: InputDecoration(
                      hintText: 'exemple@email.com',
                      suffixIcon: const Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ===== MOT DE PASSE =====
                  const Text('Mot de Passe'),
                  const SizedBox(height: 6),
                  TextField(
                    // 6. AJOUTEZ LE CONTROLLER
                    controller: _passwordController,
                    obscureText: hidePassword,
                    decoration: InputDecoration(
                      hintText: '********',
                      suffixIcon: IconButton(
                        icon: Icon(
                          hidePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ===== REMEMBER / FORGOT =====
                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,
                        onChanged: (value) {
                          setState(() {
                            rememberMe = value!;
                          });
                        },
                      ),
                      const Text('Se souvenir de moi ?'),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          // Action pour mot de passe oublié
                        },
                        child: const Text(
                          'Mot de Passe Oublié ?',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // ===== BOUTON LOGIN =====
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0A5CA8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      // 7. CHANGEZ L'ONPRESSED POUR APPELER _handleLogin
                      onPressed: _handleLogin, // ← MODIFIÉ ICI
                      child: const Text(
                        'SE CONNECTER',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  // ===== INSCRIPTION =====
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Vous n'avez pas de compte ? "),
                      GestureDetector(
                        onTap: () {
                          // Navigation vers la page d'inscription
                        },
                        child: const Text(
                          'Inscrivez-vous.',
                          style: TextStyle(
                            color: Color(0xFF0A5CA8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // ===== BARRE D'ICÔNES =====
                  Container(
                    margin: const EdgeInsets.only(top: 40),
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // ICÔNE 1: MAISON
                        GestureDetector(
                          onTap: () {
                            // Action pour l'icône maison
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0A5CA8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.home,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),

                        // ICÔNE 2: PAGE
                        GestureDetector(
                          onTap: () {
                            // Action pour l'icône page
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFF0A5CA8), width: 2),
                            ),
                            child: const Icon(
                              Icons.description,
                              color: Color(0xFF0A5CA8),
                              size: 28,
                            ),
                          ),
                        ),

                        // ICÔNE 3: BARRE DE RECHERCHE
                        GestureDetector(
                          onTap: () {
                            // Action pour l'icône recherche
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFF0A5CA8), width: 2),
                            ),
                            child: const Icon(
                              Icons.search,
                              color: Color(0xFF0A5CA8),
                              size: 28,
                            ),
                          ),
                        ),

                        // ICÔNE 4: PETIT BONHOMME (PROFIL)
                        GestureDetector(
                          onTap: () {
                            // Action pour l'icône profil
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFF0A5CA8), width: 2),
                            ),
                            child: const Icon(
                              Icons.person,
                              color: Color(0xFF0A5CA8),
                              size: 28,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}