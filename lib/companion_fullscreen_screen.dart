import 'package:material_ui/material_ui.dart';

import 'companion_character.dart';

class CompanionFullscreenScreen extends StatelessWidget {
  final String companion;

  const CompanionFullscreenScreen({super.key, required this.companion});

  @override
  Widget build(BuildContext context) {
    final isKitu = companion.toLowerCase() == 'kitu';

    return Scaffold(
      backgroundColor: const Color(0xFF17132F),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isKitu
                ? [const Color(0xFF182C59), const Color(0xFF17132F)]
                : [const Color(0xFF642F59), const Color(0xFF17132F)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      companion,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: Transform.scale(
                    scale: 1.45,
                    child: CompanionCharacter(companion: companion),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  'Your $companion is here 💜',
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
