import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'expressions_screen.dart';

class LivingWorldScreen extends StatelessWidget {
  const LivingWorldScreen({super.key});

  static const Color background = Color(0xFF100D20);
  static const Color surface = Color(0xFF211A38);
  static const Color purple = Color(0xFFB98AFF);

  Widget _worldCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 25),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: GoogleFonts.poppins(color: Colors.white60, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Living World',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF39245E), Color(0xFF1C2447)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.auto_awesome,
                      color: Color(0xFFFFD98A),
                      size: 30,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Welcome to Your Fun World!',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'A special world of fun, friendship and little surprises.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/characters/kitu.png',
                          height: 145,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 8),
                        Image.asset(
                          'assets/characters/bitu_provisional.png',
                          height: 145,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Kitu 💙  &  Bitu 💗',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              Text(
                'Explore Your World',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Fun experiences are waiting for you.',
                style: GoogleFonts.poppins(color: Colors.white60, fontSize: 12),
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.18,
                children: [
                  _worldCard(
                    icon: Icons.emoji_emotions_outlined,
                    title: 'Expressions',
                    subtitle: 'Smiles, reactions & fun',
                    color: const Color(0xFFFFC46B),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ExpressionsScreen(),
                        ),
                      );
                    },
                  ),
                  _worldCard(
                    icon: Icons.music_note_rounded,
                    title: 'Dance Studio',
                    subtitle: 'Dance with Kitu & Bitu',
                    color: const Color(0xFFFF82C5),
                  ),
                  _worldCard(
                    icon: Icons.sports_esports_rounded,
                    title: 'Mini Games',
                    subtitle: 'Play and enjoy together',
                    color: const Color(0xFF72C8FF),
                  ),
                  _worldCard(
                    icon: Icons.favorite_rounded,
                    title: 'Virtual Date',
                    subtitle: 'Cute moments together',
                    color: const Color(0xFFFF8E9E),
                  ),
                  _worldCard(
                    icon: Icons.celebration_rounded,
                    title: 'Daily Surprises',
                    subtitle: 'Discover something new',
                    color: const Color(0xFFC59AFF),
                  ),
                  _worldCard(
                    icon: Icons.card_giftcard_rounded,
                    title: 'Gifts & Rewards',
                    subtitle: 'Collect special treats',
                    color: const Color(0xFFFFD36E),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Center(
                child: Text(
                  'Your world. Your moments. Your Kitu Bitu.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(color: purple, fontSize: 11),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
