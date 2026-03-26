import 'package:flutter/material.dart';
import '../constante/app_color.dart';
import 'auth/signup_screen.dart';

// ═══════════════════════════════════════════════════════════════
// ÉCRAN 1 — SPLASH SCREEN
// Affiché au lancement de l'app, redirige vers l'inscription
// après la fin de l'animation.
// ═══════════════════════════════════════════════════════════════
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // Contrôleur principal de l'animation d'entrée
  late AnimationController _controller;

  // Animation de fondu pour l'ensemble du contenu
  late Animation<double> _fadeIn;

  // Animation de mise à l'échelle pour l'icône bouclier
  late Animation<double> _scaleIcon;

  // Animation de glissement vers le haut pour le texte
  late Animation<double> _slideUp;

  @override
  void initState() {
    super.initState();

    // Durée totale de l'animation d'entrée
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    // Fondu progressif du contenu
    _fadeIn = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );

    // Apparition de l'icône avec rebond (easeOutBack)
    _scaleIcon = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
      ),
    );

    // Glissement vers le haut du texte
    _slideUp = Tween<double>(begin: 30, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 0.8, curve: Curves.easeOut),
      ),
    );

    // Après l'animation, redirection automatique vers la page d'inscription
    _controller.forward().then((_) {
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) {
          Navigator.of(context).pushReplacement(
            PageRouteBuilder(
              pageBuilder: (_, __, ___) => const SignupScreen(),
              transitionsBuilder: (_, anim, __, child) =>
                  FadeTransition(opacity: anim, child: child),
              transitionDuration: const Duration(milliseconds: 500),
            ),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Dégradé vertical du fond (lavande clair → lavande moyen)
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.gradientTop,
              AppColors.gradientMid,
              AppColors.gradientBot,
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ─── Contenu principal centré verticalement ───────────
              Expanded(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) => Opacity(
                    opacity: _fadeIn.value,
                    child: Transform.translate(
                      offset: Offset(0, _slideUp.value),
                      child: child,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Icône bouclier dans un cercle blanc avec ombre douce
                      AnimatedBuilder(
                        animation: _scaleIcon,
                        builder: (context, child) =>
                            Transform.scale(scale: _scaleIcon.value, child: child),
                        child: Container(
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.brandPurple.withOpacity(0.15),
                                blurRadius: 24,
                                spreadRadius: 4,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.shield_rounded,
                              size: 40,
                              color: AppColors.brandPurple,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Nom de l'application
                      const Text(
                        'SafeHer',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: AppColors.brandPurple,
                          letterSpacing: 0.5,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Slogan de l'application
                      Text(
                        'Votre espace de sérénité',
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.brandPurple.withOpacity(0.75),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ─── Points de pagination (indicateur d'étape) ────────
              AnimatedBuilder(
                animation: _fadeIn,
                builder: (context, child) =>
                    Opacity(opacity: _fadeIn.value, child: child),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      3,
                          (i) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        // Le premier point est plus large pour indiquer la page active
                        width: i == 0 ? 20 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: i == 0
                              ? AppColors.brandPurple
                              : AppColors.brandPurple.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // ─── Pied de page avec mention de sécurité ───────────
              AnimatedBuilder(
                animation: _fadeIn,
                builder: (context, child) =>
                    Opacity(opacity: _fadeIn.value * 0.7, child: child),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Text(
                    '© SÉCURISÉ PAR SAFEHER-GLOBAL',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.brandPurple.withOpacity(0.45),
                      letterSpacing: 1.4,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}