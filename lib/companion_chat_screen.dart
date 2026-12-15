import 'package:material_ui/material_ui.dart';

import 'companion_character.dart';
import 'companion_fullscreen_screen.dart';

class CompanionChatScreen extends StatefulWidget {
  final String companion;

  const CompanionChatScreen({super.key, required this.companion});

  @override
  State<CompanionChatScreen> createState() => _CompanionChatScreenState();
}

class _CompanionChatScreenState extends State<CompanionChatScreen> {
  final TextEditingController messageController = TextEditingController();

  final List<String> messages = [];

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  void sendMessage() {
    final message = messageController.text.trim();

    if (message.isEmpty) return;

    setState(() {
      messages.add(message);
      messageController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Your message is saved on this screen. Replies will be connected next.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isKitu = widget.companion.toLowerCase() == 'kitu';

    return Scaffold(
      backgroundColor: const Color(0xFF17132F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF29204F),
        foregroundColor: Colors.white,
        title: Text('${widget.companion} - Companion'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CompanionFullscreenScreen(
                          companion: widget.companion,
                        ),
                      ),
                    );
                  },
                  child: SizedBox(
                    height: 230,
                    child: CompanionCharacter(companion: widget.companion),
                  ),
                ),
                Text(
                  'Hi! I am ${widget.companion} 💙',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Your friendly companion is here.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
                const Divider(color: Colors.white24),
                Expanded(
                  child: messages.isEmpty
                      ? Center(
                          child: Text(
                            'Start a conversation with ${widget.companion}!',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: messages.length,
                          itemBuilder: (context, index) {
                            return Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(13),
                                decoration: BoxDecoration(
                                  color: isKitu
                                      ? const Color(0xFF493E91)
                                      : const Color(0xFF9C477C),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  messages[index],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 18),
            decoration: const BoxDecoration(color: Color(0xFF292342)),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Message ${widget.companion}...',
                      hintStyle: const TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: const Color(0xFF17132F),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: (_) => sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: sendMessage,
                  icon: const Icon(Icons.send_rounded, color: Colors.white),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF7659F5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
