import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:medical_flutter/home.dart'; // Make sure this path is correct for your project structure

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Variable pour gérer la visibilité du mot de passe
  bool _isPasswordObscured = true;

  @override
  Widget build(BuildContext context) {
    // Définition des couleurs clés
    const Color primaryBlue = Color(0xFF2962FF);
    const Color textFieldBackground = Color(0xFFF1F4FF);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // Barre de navigation personnalisée
        scrolledUnderElevation: 0,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            // Corrected: Navigate back or to a specific page.
            // If you want to go back to the previous screen (if one exists):
            // Navigator.pop(context);
            // If you want to go to the HomePage, as initially done in the example back button:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomePage()),
            );
          },
        ),
        title: const Text(
          'Log In',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        // Permet le défilement sur les petits écrans
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // --- Texte de bienvenue ---
              const Text(
                'Welcome',
                style: TextStyle(
                  color: primaryBlue,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),

              // --- Champ Email ---
              const Text('Email or Mobile Number',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'example@example.com',
                  filled: true,
                  fillColor: textFieldBackground,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // --- Champ Mot de passe ---
              const Text('Password',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextField(
                obscureText: _isPasswordObscured, // Masque le texte
                decoration: InputDecoration(
                  hintText: '••••••••••••',
                  filled: true,
                  fillColor: textFieldBackground,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  // Icône pour afficher/masquer le mot de passe
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordObscured
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Colors.grey.shade600,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordObscured = !_isPasswordObscured;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // --- Lien "Mot de passe oublié" ---
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    // Logic for "Forget Password"
                    print('Forget Password link tapped');
                  },
                  child: const Text(
                    'Forget Password',
                    style: TextStyle(
                        color: primaryBlue, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // --- Bouton de Connexion ---
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to HomePage when "Log In" is pressed
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HomePage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    elevation: 4,
                    shadowColor: primaryBlue.withOpacity(0.4),
                  ),
                  child: const Text('Log In',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 40),

              // --- Options de connexion alternatives ---
              const Center(
                  child: Text('or sign up with',
                      style: TextStyle(color: Colors.grey))),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialIcon('G'), // Google
                  const SizedBox(width: 20),
                  _buildSocialIcon('f'), // Facebook
                  const SizedBox(width: 20),
                  _buildSocialIcon(Icons.fingerprint), // Biométrique
                ],
              ),
              const SizedBox(height: 50),

              // --- Lien d'inscription ---
              Center(
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 15, color: Colors.grey),
                    children: <TextSpan>[
                      const TextSpan(text: 'Don\'t have an account? '),
                      TextSpan(
                        text: 'Sign Up',
                        style: const TextStyle(
                          color: primaryBlue,
                          fontWeight: FontWeight.bold,
                        ),
                        // Rend le texte cliquable
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            print('Sign Up link tapped');
                            // You might want to navigate to a SignUpPage here
                          },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget helper pour construire les icônes de connexion sociale
  Widget _buildSocialIcon(dynamic iconData) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Color(0xFFF1F4FF),
        shape: BoxShape.circle,
      ),
      child: iconData is IconData
          ? Icon(iconData, color: Colors.grey.shade800, size: 28)
          : Text(
              iconData as String,
              style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2962FF)),
            ),
    );
  }
}
