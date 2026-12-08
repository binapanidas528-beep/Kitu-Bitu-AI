
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  final String displayName;
  final String uniqueId;
  final String companion;

  const HomeScreen({
    super.key,
    required this.displayName,
    required this.uniqueId,
    required this.companion,
  });

  @override
  Widget build(BuildContext context) {
    final isKitu = companion == 'Kitu';

    return Scaffold(
      backgroundColor: const Color(0xFF17132F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF29204F),
        foregroundColor: Colors.white,
        title: const Text(
          'Kitu Bitu',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, $displayName! 👋',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Stay close to the people who matter.',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 22),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF7659F5),
                      Color(0xFF292C65),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Profile',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      displayName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'KBA ID: $uniqueId',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF292342),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white24),
                ),
                child: Column(
                  children: [
                    Text(
                      isKitu ? '💙' : '💗',
                      style: const TextStyle(fontSize: 55),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your companion: $companion',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Stay Connected',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              featureCard(
                icon: Icons.person_add_alt_1,
                title: 'Find Friends & Family',
                subtitle: 'Connect using Username or KBA ID',
                onTap: () {},
              ),
              featureCard(
                icon: Icons.chat_bubble_outline,
                title: 'Private Chat',
                subtitle: 'Chat with your accepted connections',
                onTap: () {},
              ),
              featureCard(
                icon: Icons.photo_library_outlined,
                title: 'Photos & Media',
                subtitle: 'Share special moments with connections',
                onTap: () {},
              ),
              featureCard(
                icon: Icons.favorite_outline,
                title: 'Your Companion',
                subtitle: 'Spend time with $companion',
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget featureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      color: const Color(0xFF292342),
      margin: const EdgeInsets.only(bottom: 13),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 9,
        ),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF49366F),
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white70),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white70,
          size: 16,
        ),
      ),
    );
  }
}
