
import 'package:material_ui/material_ui.dart';

class ProfileSetupScreen extends StatefulWidget {
  final String initialDisplayName;
  final String uniqueId;
  final Future<void> Function(String displayName, String companion)
      onContinue;

  const ProfileSetupScreen({
    super.key,
    required this.initialDisplayName,
    required this.uniqueId,
    required this.onContinue,
  });

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  late final TextEditingController nameController;

  String? selectedCompanion;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(
      text: widget.initialDisplayName,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  Future<void> continueSetup() async {
    final displayName = nameController.text.trim();

    if (displayName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your display name')),
      );
      return;
    }

    if (selectedCompanion == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose Kitu or Bitu')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await widget.onContinue(displayName, selectedCompanion!);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Something went wrong: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Widget companionCard({
    required String name,
    required String subtitle,
    required String emoji,
    required String value,
  }) {
    final isSelected = selectedCompanion == value;

    return InkWell(
      onTap: () {
        setState(() => selectedCompanion = value);
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF49366F)
              : const Color(0xFF292342),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFB99AFF)
                : Colors.white24,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 38)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Color(0xFFD2B7FF)),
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
        title: const Text('Set Up Your Profile'),
        backgroundColor: const Color(0xFF29204F),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              const Text(
                '💜 Let’s Create Your Profile!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Make your Kitu-Bitu experience yours.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 28),

              const Center(
                child: CircleAvatar(
                  radius: 55,
                  backgroundColor: Color(0xFF49366F),
                  child: Icon(
                    Icons.person,
                    size: 65,
                    color: Colors.white70,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Profile photo upload will be added later',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),

              const SizedBox(height: 28),
              const Text(
                'Display Name',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: nameController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Enter your display name',
                  hintStyle: const TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.08),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),

              const SizedBox(height: 28),
              const Text(
                'Choose Your AI Companion',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'You can choose the companion you feel comfortable with.',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 16),

              companionCard(
                name: 'Kitu',
                subtitle: 'Your AI Boy Companion',
                emoji: '💙',
                value: 'Kitu',
              ),
              const SizedBox(height: 14),
              companionCard(
                name: 'Bitu',
                subtitle: 'Your AI Girl Companion',
                emoji: '💗',
                value: 'Bitu',
              ),

              const SizedBox(height: 28),
              Text(
                'Your KBA ID: ${widget.uniqueId}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 22),

              ElevatedButton(
                onPressed: isLoading ? null : continueSetup,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7659F5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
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
