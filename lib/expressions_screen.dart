import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class ExpressionsScreen extends StatelessWidget {
  const ExpressionsScreen({super.key});

  static const Color background = Color(0xFF100D20);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: background,
        appBar: AppBar(
          backgroundColor: background,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'Expressions Studio',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          bottom: const TabBar(
            indicatorColor: Color(0xFFB98AFF),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white54,
            tabs: [
              Tab(text: 'Kitu 💙'),
              Tab(text: 'Bitu 💗'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [_KituExpressionView(), _BituExpressionView()],
        ),
      ),
    );
  }
}

class _KituExpressionView extends StatelessWidget {
  const _KituExpressionView();

  @override
  Widget build(BuildContext context) {
    return const _ExpressionContent(
      name: 'Kitu 💙',
      description: 'Kitu is here with his friendly blinking animation.',
      asset: 'assets/characters/kitu_blink_preview.gif',
      accent: Color(0xFF72C8FF),
    );
  }
}

class _BituExpressionView extends StatelessWidget {
  const _BituExpressionView();

  @override
  Widget build(BuildContext context) {
    return const _ExpressionContent(
      name: 'Bitu 💗',
      description: 'Watch Bitu smile, wink, wave and share lovely moments.',
      asset: 'assets/characters/bitu_expressions.gif',
      accent: Color(0xFFFF82C5),
    );
  }
}

class _ExpressionContent extends StatefulWidget {
  final String name;
  final String description;
  final String asset;
  final Color accent;

  const _ExpressionContent({
    required this.name,
    required this.description,
    required this.asset,
    required this.accent,
  });

  @override
  State<_ExpressionContent> createState() => _ExpressionContentState();
}

class _ExpressionContentState extends State<_ExpressionContent> {
  String? selectedReaction;

  static const List<Map<String, String>> reactions = [
    {'emoji': '😊', 'name': 'Smile'},
    {'emoji': '😉', 'name': 'Wink'},
    {'emoji': '👋', 'name': 'Wave'},
    {'emoji': '😘', 'name': 'Kiss'},
    {'emoji': '❤️', 'name': 'Heart'},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            widget.name,
            style: GoogleFonts.poppins(
              color: widget.accent,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.description,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 24),
          Container(
            height: 390,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF211A38),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: widget.accent.withValues(alpha: 0.4)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                widget.asset,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Choose a Reaction',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 10,
            children: reactions.map((reaction) {
              final name = reaction['name']!;
              final selected = selectedReaction == name;

              return ChoiceChip(
                label: Text('${reaction['emoji']} $name'),
                selected: selected,
                onSelected: (_) {
                  setState(() {
                    selectedReaction = name;
                  });
                },
                selectedColor: widget.accent.withValues(alpha: 0.3),
                backgroundColor: const Color(0xFF211A38),
                labelStyle: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
                side: BorderSide(
                  color: widget.accent.withValues(alpha: selected ? 0.9 : 0.35),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Text(
            selectedReaction == null
                ? 'Select your favourite reaction!'
                : '$selectedReaction selected — animation coming soon!',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(color: widget.accent, fontSize: 12),
          ),
          const SizedBox(height: 20),
          Text(
            'More expressions coming soon!',
            style: GoogleFonts.poppins(color: widget.accent, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
