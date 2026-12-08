import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const KituBituApp());
}



class KituBituApp extends StatelessWidget {
  const KituBituApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kitu-Bitu AI',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8957E5),
        ),
      ),
      home: const LanguageScreen(),
    );
  }
}

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final List<Map<String, String>> languages = [
    {'name': 'हिंदी', 'english': 'Hindi'},
    {'name': 'English', 'english': 'English'},
    {'name': 'ଓଡ଼ିଆ', 'english': 'Odia'},
    {'name': 'বাংলা', 'english': 'Bengali'},
    {'name': 'தமிழ்', 'english': 'Tamil'},
    {'name': 'తెలుగు', 'english': 'Telugu'},
    {'name': 'मराठी', 'english': 'Marathi'},
    {'name': 'ગુજરાતી', 'english': 'Gujarati'},
    {'name': 'ਪੰਜਾਬੀ', 'english': 'Punjabi'},
    {'name': 'മലയാളം', 'english': 'Malayalam'},
    {'name': 'ಕನ್ನಡ', 'english': 'Kannada'},
    {'name': 'اردو', 'english': 'Urdu'},
    {'name': 'Español', 'english': 'Spanish'},
    {'name': 'Français', 'english': 'French'},
    {'name': 'العربية', 'english': 'Arabic'},
    {'name': 'Português', 'english': 'Portuguese'},
  ];

  String selectedLanguage = 'Hindi';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF17132F),
              Color(0xFF35205F),
              Color(0xFF7046A5),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 35),
                const Text(
                  '❤️',
                  style: TextStyle(fontSize: 58),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Kitu-Bitu AI',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Your connection, beyond distance.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 42),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Choose your language',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'अपनी पसंद की भाषा चुनें',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: languages.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 2.5,
                  ),
                  itemBuilder: (context, index) {
                    final language = languages[index];
                    final isSelected =
                        selectedLanguage == language['english'];

                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        setState(() {
                          selectedLanguage = language['english']!;
                        });
                      },
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFE8D8FF)
                              : Colors.white.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFE8D8FF)
                                : Colors.white30,
                            width: 1.3,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (isSelected)
                              const Icon(
                                Icons.check_circle,
                                color: Color(0xFF7046A5),
                                size: 18,
                              ),
                            if (isSelected)
                              const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                language['name']!,
                                style: TextStyle(
                                  color: isSelected
                                      ? const Color(0xFF35205F)
                                      : Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE8D8FF),
                      foregroundColor: const Color(0xFF35205F),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WelcomeScreen(
                            language: selectedLanguage,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'Continue →',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'You can change your language later.',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  final String language;

  const WelcomeScreen({super.key, required this.language});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17132F),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('💜', style: TextStyle(fontSize: 75)),
                const SizedBox(height: 20),
                const Text(
                  'Welcome to Kitu-Bitu AI',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'Your selected language: $language',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Stay connected with the people who matter.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 35),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreateAccountScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Get Started',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Change Language',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String generateUniqueId() {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = math.Random.secure();

    final suffix = List.generate(
      6,
      (_) => characters[random.nextInt(characters.length)],
    ).join();

    return 'KBA-$suffix';
  }

  Future<String> saveUserProfile(User user) async {
    final db = FirebaseFirestore.instance;
    final privateRef = db.collection('users').doc(user.uid);

    for (var attempt = 0; attempt < 10; attempt++) {
      final uniqueId = generateUniqueId();
      final publicRef = db.collection('publicProfiles').doc(uniqueId);

      final saved = await db.runTransaction<bool>((transaction) async {
        final publicSnapshot = await transaction.get(publicRef);
        final privateSnapshot = await transaction.get(privateRef);

        if (publicSnapshot.exists) return false;

        if (privateSnapshot.exists) {
          throw StateError('User profile already exists.');
        }

        final name = nameController.text.trim();

        transaction.set(privateRef, {
          'uid': user.uid,
          'name': name,
          'email': user.email,
          'uniqueId': uniqueId,
          'createdAt': FieldValue.serverTimestamp(),
        });

        transaction.set(publicRef, {
          'uid': user.uid,
          'uniqueId': uniqueId,
          'displayName': name,
          'photoUrl': null,
          'createdAt': FieldValue.serverTimestamp(),
        });

        return true;
      });

      if (saved) return uniqueId;
    }

    throw StateError('Could not generate a unique ID. Please try again.');
  }

  Future<void> createAccount() async {
    if (!_formKey.currentState!.validate()) return;

    User? newlyCreatedUser;

    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      final user = credential.user;
      if (user == null) {
        throw StateError('Account creation failed. Please try again.');
      }

      newlyCreatedUser = user;

      await user.updateDisplayName(nameController.text.trim());

      final uniqueId = await saveUserProfile(user);

      newlyCreatedUser = null;

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Account created successfully! Your ID: $uniqueId 💜',
          ),
          duration: const Duration(seconds: 6),
        ),
      );
    } on FirebaseAuthException catch (e) {
      final userToRollback = newlyCreatedUser;
      if (userToRollback != null) {
        try {
          await userToRollback.delete();
        } catch (_) {}
      }

      if (!mounted) return;

      String message;

      switch (e.code) {
        case 'email-already-in-use':
          message = 'This email is already registered.';
          break;
        case 'invalid-email':
          message = 'Please enter a valid email.';
          break;
        case 'weak-password':
          message = 'Please choose a stronger password.';
          break;
        default:
          message = e.message ?? 'Account creation failed.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e) {
      final userToRollback = newlyCreatedUser;
      if (userToRollback != null) {
        try {
          await userToRollback.delete();
        } catch (_) {}
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Registration failed: $e')),
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17132F),
      appBar: AppBar(
        title: const Text('Create Account'),
        backgroundColor: const Color(0xFF29204F),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  '💜 Join Kitu-Bitu AI',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Create your account to get started.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 30),
                _buildField(
                  controller: nameController,
                  label: 'Full Name',
                  icon: Icons.person,
                ),
                const SizedBox(height: 16),
                _buildField(
                  controller: emailController,
                  label: 'Email Address',
                  icon: Icons.email,
                ),
                const SizedBox(height: 16),
                _buildField(
                  controller: passwordController,
                  label: 'Password',
                  icon: Icons.lock,
                  obscure: true,
                ),
                const SizedBox(height: 16),
                _buildField(
                  controller: confirmPasswordController,
                  label: 'Confirm Password',
                  icon: Icons.lock_outline,
                  obscure: true,
                ),
                const SizedBox(height: 28),
                SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    onPressed: createAccount,
                     
                    child: const Text(
                      'Create Account',
                      style: TextStyle(fontSize: 17),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Login will be added next!'),
                      ),
                    );
                  },
                  child: const Text(
                    'Already have an account? Login',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.08),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter $label';
        }
        if (label == 'Email Address' && !value.contains('@')) {
          return 'Please enter a valid email';
        }
        if (label == 'Password' && value.length < 6) {
          return 'Password must be at least 6 characters';
        }
        if (label == 'Confirm Password' &&
            value != passwordController.text) {
          return 'Passwords do not match';
        }
        return null;
      },
    );
  }
}
