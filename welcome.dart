import 'package:flutter/material.dart';
import 'package:medical_flutter/login.dart';

// Vous pouvez lancer cet écran directement depuis main() pour le tester
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Définition des couleurs clés du design
    const Color primaryBlue = Color(0xFF2962FF);
    const Color lightBlueBackground = Color(0xFFD6E2FF);
    const Color textGrey = Color(0xFF6C757D);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            // Aligne les éléments sur toute la largeur disponible
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Un Spacer pour pousser le contenu vers le bas, créant un espace en haut
              const Spacer(flex: 2),

              // --- Section Logo et Titre ---
              Image.asset(
                'assets/logo.png', // Chemin vers votre logo
                height: 80,
                // Applique la couleur bleue au logo.
                // Utile si votre fichier logo est blanc ou d'une seule couleur.
                color: primaryBlue,
              ),
              const SizedBox(height: 20),
              const Text(
                'Skin First',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: primaryBlue,
                  fontSize: 48,
                  fontWeight: FontWeight.w300, // Police fine
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Dermatology Center',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: primaryBlue,
                  fontSize: 16,
                  fontWeight: FontWeight.w500, // Police légèrement plus épaisse
                ),
              ),

              const Spacer(flex: 2),

              // --- Texte descriptif (Lorem Ipsum) ---
              const Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textGrey,
                  fontSize: 14,
                  height: 1.5, // Interligne pour une meilleure lisibilité
                ),
              ),

              const Spacer(flex: 3),

              // --- Section des Boutons ---
              // Bouton "Log In"
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  // Ajoute une légère ombre pour faire ressortir le bouton
                  elevation: 4,
                  shadowColor: primaryBlue.withOpacity(0.4),
                ),
                child: const Text(
                  'Log In',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),

              // Bouton "Sign Up"
              ElevatedButton(
                onPressed: () {
                  print('Sign Up button pressed');
                },
                style: ElevatedButton.styleFrom(
                  // Couleur de fond bleu clair
                  backgroundColor: lightBlueBackground,
                  // Couleur du texte bleu foncé
                  foregroundColor: primaryBlue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  // Pas d'ombre pour un bouton secondaire
                  elevation: 0,
                ),
                child: const Text(
                  'Sign Up',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
