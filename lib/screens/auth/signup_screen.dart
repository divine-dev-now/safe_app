import 'package:flutter/material.dart';
import '/constante/app_color.dart';
import '../home_screen.dart';

// ═══════════════════════════════════════════════════════════════
// ÉCRAN 2 — INSCRIPTION (SIGNUP)
// Permet à l'utilisatrice de créer son profil SafeHer.
// Redirige vers la page d'accueil après validation.
// ═══════════════════════════════════════════════════════════════
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // Contrôleurs pour les champs de saisie
  final TextEditingController _pseudoCtrl   = TextEditingController();
  final TextEditingController _emailCtrl    = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();

  // État de la case "Rester anonyme pour la communauté"
  bool _resterAnonyme = false;

  // Basculer la visibilité du mot de passe
  bool _mdpVisible = false;

  @override
  void dispose() {
    // Libération des contrôleurs pour éviter les fuites mémoire
    _pseudoCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  // Navigue vers la page d'accueil avec une transition en fondu
  void _commencer() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const HomeScreen(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Logo centré en haut de la page ──────────────────
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: const BoxDecoration(
                        color: AppColors.gradientTop,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.shield_rounded,
                        size: 28,
                        color: AppColors.brandPurple,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'SafeHer',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.brandPurple,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // ─── Titre et sous-titre de la page ──────────────────
              const Text(
                'Créer un profil',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Bienvenue dans votre nouvel espace\nde sécurité partagée.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 28),

              // ─── Champ : Nom ou pseudonyme ────────────────────────
              _buildLabel('Nom ou pseudonyme'),
              const SizedBox(height: 6),
              _buildTextField(
                controller: _pseudoCtrl,
                hint: 'Comment préférez-vous être ap...',
              ),

              const SizedBox(height: 16),

              // ─── Champ : E-mail ou numéro de téléphone ────────────
              _buildLabel('E-mail ou téléphone'),
              const SizedBox(height: 6),
              _buildTextField(
                controller: _emailCtrl,
                hint: 'contact@example.com',
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 16),

              // ─── Champ : Mot de passe avec bouton de visibilité ───
              _buildLabel('Mot de passe'),
              const SizedBox(height: 6),
              _buildTextField(
                controller: _passwordCtrl,
                hint: '••••••••',
                obscure: !_mdpVisible,
                suffix: IconButton(
                  icon: Icon(
                    _mdpVisible ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.grey,
                    size: 20,
                  ),
                  onPressed: () => setState(() => _mdpVisible = !_mdpVisible),
                ),
              ),

              const SizedBox(height: 16),

              // ─── Case à cocher : Rester anonyme ──────────────────
              Row(
                children: [
                  Checkbox(
                    value: _resterAnonyme,
                    onChanged: (v) =>
                        setState(() => _resterAnonyme = v ?? false),
                    activeColor: AppColors.brandPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Text(
                    'Rester anonyme pour la\ncommunauté',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // ─── Bouton principal : Commencer l'expérience ────────
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _commencer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.brandPurple,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Commencer l'expérience",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ─── Lien : Déjà membre ? Se connecter ───────────────
              Center(
                child: GestureDetector(
                  onTap: _commencer, // Pour la démo, redirige vers la Home
                  child: RichText(
                    text: TextSpan(
                      text: 'Déjà membre ? ',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                      children: const [
                        TextSpan(
                          text: 'Se connecter',
                          style: TextStyle(
                            color: AppColors.brandPurple,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // ─── Note de bas de page sur la sécurité des données ──
              Center(
                child: Column(
                  children: [
                    Icon(Icons.lock_outline,
                        size: 14, color: Colors.grey.shade400),
                    const SizedBox(height: 4),
                    Text(
                      'Vos données sont cryptées et protégées.\n'
                          'SafeHer utilise un cryptage de bout en bout pour garantir\n'
                          'la confidentialité totale de votre profil et de vos échanges.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey.shade400,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Widget helper : étiquette de champ ──────────────────────────
  Widget _buildLabel(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: Color(0xFF2D2D2D),
    ),
  );

  // ─── Widget helper : champ de saisie stylisé ─────────────────────
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffix,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.grey, fontSize: 13),
        suffixIcon: suffix,
        filled: true,
        fillColor: const Color(0xFFF7F6FD),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.inputBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
          const BorderSide(color: AppColors.brandPurple, width: 1.5),
        ),
      ),
    );
  }
}