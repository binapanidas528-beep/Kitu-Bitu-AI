
import 'package:material_ui/material_ui.dart';

class CompanionSelectionScreen extends StatefulWidget {
  final Future<void> Function(String companion) onContinue;

  const CompanionSelectionScreen({
    super.key,
    required this.onContinue,
  });

  @override
  State<CompanionSelectionScreen> createState() =>
      _CompanionSelectionScreenState();
}

class _CompanionSelectionScreenState
    extends State<CompanionSelectionScreen> {
  String? selectedCompanion;
  bool isLoading = false;

  Future<void> continueNext() async {
    if (selectedCompanion == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose Kitu or Bitu')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await widget.onContinue(selectedCompanion!);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Something went wrong: $e')),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Widget companionCard({
    required String name,
    required String emoji,
    required String value,
    required String description,
  }) {
    final isSelected = selectedCompanion == value;

    return InkWell(
      onTap: isLoading
          ? null
          : () => setState(() => selectedCompanion = value),
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 28,
          horizontal: 20,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF49366F)
              : const Color(0xFF292342),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFB99AFF)
                : Colors.white24,
            width: isSelected ? 2.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Image.asset(
  value == 'Kitu'
      ? 'assets/characters/kitu.png'
      : 'assets/characters/bitu_provisional.png',
  height: 190,
  width: 150,
  fit: BoxFit.contain,
),
            const SizedBox(height: 12),
            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70),
            ),
            if (isSelected) ...[
              const SizedBox(height: 12),
              const Icon(
                Icons.check_circle,
                color: Color(0xFFD2B7FF),
                size: 28,
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17132F),
      appBar: AppBar(
        title: const Text('Choose Your Companion'),
        backgroundColor: const Color(0xFF29204F),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 15),
              const Text(
                'Who would you like to choose? 💜',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              companionCard(
                name: 'Kitu',
                emoji: '💙',
                value: 'Kitu',
                description: 'Your friendly companion',
              ),
              const SizedBox(height: 20),
              companionCard(
                name: 'Bitu',
                emoji: '💗',
                value: 'Bitu',
                description: 'Your caring companion',
              ),
              const SizedBox(height: 35),
              ElevatedButton(
                onPressed: isLoading ? null : continueNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7659F5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(17),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text(
                        'Continue',
                        style: TextStyle(fontSize: 17),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
