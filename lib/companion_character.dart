import 'package:material_ui/material_ui.dart';

class CompanionCharacter extends StatefulWidget {
  final String companion;

  const CompanionCharacter({super.key, required this.companion});

  @override
  State<CompanionCharacter> createState() => _CompanionCharacterState();
}

class _CompanionCharacterState extends State<CompanionCharacter>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isKitu = widget.companion.toLowerCase() == 'kitu';

    final imagePath = isKitu
        ? 'assets/characters/kitu_blink_preview.gif'
        : 'assets/characters/bitu_expressions.gif';

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final movement = controller.value * 7;
        final breathingScale = 0.985 + (controller.value * 0.025);
        final gentleTilt = (controller.value - 0.5) * 0.012;

        return SizedBox(
          height: 380,
          width: 240,
          child: Transform.translate(
            offset: Offset(0, -movement),
            child: Transform.rotate(
              angle: gentleTilt,
              child: Transform.scale(
                scale: breathingScale,
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Text(
                        'Character image not found',
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
