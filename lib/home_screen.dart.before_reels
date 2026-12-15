import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';

import 'companion_character.dart';
import 'companion_chat_screen.dart';
import 'companion_fullscreen_screen.dart';
import 'photos_media_screen.dart';
import 'living_world_screen.dart';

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

  static const Color background = Color(0xFF100D20);
  static const Color surface = Color(0xFF211A38);
  static const Color purple = Color(0xFF9675FF);
  static const Color lightPurple = Color(0xFFC5A9FF);

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF49366F),
      ),
    );
  }

  void _openChat(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CompanionChatScreen(companion: companion),
      ),
    );
  }

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    if (!context.mounted) return;

    Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
  }

  Future<void> _copyKbaId(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: uniqueId));
    if (!context.mounted) return;
    _showMessage(context, 'KBA ID copied!');
  }

  void _showProfile(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Profile',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            _profileLine(Icons.person_outline, displayName),
            _profileLine(Icons.badge_outlined, uniqueId),
            _profileLine(Icons.favorite_outline, companion),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
                label: const Text('Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileLine(IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Icon(icon, color: lightPurple),
          const SizedBox(width: 12),
          Expanded(
            child: Text(value, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _quickCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 155,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFF49366F),
                child: Icon(icon, color: Colors.white),
              ),
              const SizedBox(height: 13),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.white60, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isKitu = companion.toLowerCase().contains('kitu');
    final characterAsset = isKitu
        ? 'assets/characters/kitu.png'
        : 'assets/characters/bitu_provisional.png';

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 18,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Kitu Bitu',
              style: GoogleFonts.dancingScript(
                color: Colors.white,
                fontSize: 29,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 5),
            const Text('💜', style: TextStyle(fontSize: 19)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () =>
                _showMessage(context, 'You have no new notifications.'),
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          PopupMenuButton<String>(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            color: surface,
            onSelected: (value) {
              if (value == 'profile') {
                _showProfile(context);
              } else if (value == 'logout') {
                _logout(context);
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person_outline, color: Colors.white),
                    SizedBox(width: 10),
                    Text('My Profile', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.white),
                    SizedBox(width: 10),
                    Text('Logout', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // KBA ID
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.verified_user_outlined,
                      color: lightPurple,
                      size: 17,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      uniqueId,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    const SizedBox(width: 7),
                    InkWell(
                      onTap: () => _copyKbaId(context),
                      child: const Icon(
                        Icons.copy_rounded,
                        color: lightPurple,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Stay Connected
              _sectionTitle('Stay Connected'),
              const SizedBox(height: 15),

              SizedBox(
                height: 105,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [purple, lightPurple],
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: surface,
                            backgroundImage: AssetImage(characterAsset),
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          companion,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 22),
                    InkWell(
                      onTap: () => _showMessage(
                        context,
                        'Friend connections are coming soon.',
                      ),
                      borderRadius: BorderRadius.circular(40),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 32,
                            backgroundColor: surface,
                            child: Icon(
                              Icons.add,
                              color: lightPurple,
                              size: 30,
                            ),
                          ),
                          const SizedBox(height: 7),
                          const Text(
                            'Add Friend',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // Companion card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(12, 18, 12, 18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF30234F), Color(0xFF1C1833)],
                  ),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: lightPurple.withValues(alpha: 0.25),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.favorite,
                          color: lightPurple,
                          size: 17,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          companion,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      companion.toLowerCase() == 'kitu'
                          ? 'Hey! I am here to make your day better! 💙'
                          : 'Hello! I am so happy to see you! 💗',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                CompanionFullscreenScreen(companion: companion),
                          ),
                        );
                      },
                      child: CompanionCharacter(companion: companion),
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 9,
                      runSpacing: 9,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => _openChat(context),
                          icon: const Icon(Icons.chat_bubble_outline, size: 17),
                          label: const Text('Chat'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: purple,
                            foregroundColor: Colors.white,
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => _showMessage(
                            context,
                            'Send Vibe is coming soon.',
                          ),
                          icon: const Icon(Icons.favorite_outline, size: 17),
                          label: const Text('Send Vibe'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: lightPurple),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => _showMessage(
                            context,
                            'This feature is coming soon.',
                          ),
                          icon: const Icon(Icons.auto_awesome, size: 17),
                          label: const Text('Ask'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: lightPurple),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 27),

              // Quick Connections
              _sectionTitle('Quick Connections'),
              const SizedBox(height: 15),

              SizedBox(
                height: 145,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _quickCard(
                      icon: Icons.lock_outline,
                      title: 'Private Chat',
                      subtitle: 'Connect with friends',
                      onTap: () => _showMessage(
                        context,
                        'Private chat with friends is coming soon.',
                      ),
                    ),
                    const SizedBox(width: 12),
                    _quickCard(
                      icon: Icons.photo_library_outlined,
                      title: 'Photos & Media',
                      subtitle: 'Your shared moments',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PhotosMediaScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    _quickCard(
                      icon: Icons.qr_code_2,
                      title: 'KBA Invite Card',
                      subtitle: 'Copy your invite ID',
                      onTap: () => _copyKbaId(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // Bottom navigation
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1C1730),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: lightPurple,
        unselectedItemColor: Colors.white54,
        currentIndex: 0,
        showUnselectedLabels: true,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        onTap: (index) {
          switch (index) {
            case 0:
              break;
            case 1:
              _showMessage(context, 'Search is coming soon.');
              break;
            case 2:
              _showMessage(context, 'Create Post is coming soon.');
              break;
            case 3:
              _openChat(context);
              break;
            case 4:
              _showProfile(context);
              break;
            case 5:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LivingWorldScreen()),
              );
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Create',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Me',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.public_rounded),
            label: 'Living',
          ),
        ],
      ),
    );
  }
}
