import 'login_screen.dart';

import 'dart:math' as math;

import 'profile_photo_screen.dart';
import 'companion_selection_screen.dart';
import 'home_screen.dart';

import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import 'supabase_config.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
await Supabase.initialize(
  url: SupabaseConfig.url,
  publishableKey: SupabaseConfig.publishableKey,
  accessToken: () async {
    return await FirebaseAuth.instance.currentUser?.getIdToken();
  },
);
  runApp(const KituBituApp());
}

class KituBituApp extends StatelessWidget {
  const KituBituApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kitu Bitu',
      routes: {
        '/login': (routeContext) => LoginScreen(
          onCreateAccount: () {
            Navigator.of(routeContext).pushNamedAndRemoveUntil(
              '/',
              (route) => false,
            );
          },
        ),
      },
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8957E5)),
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

  String? selectedLanguage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF17132F), Color(0xFF35205F), Color(0xFF7046A5)],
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
                const Text('❤️', style: TextStyle(fontSize: 58)),
                const SizedBox(height: 12),
                const Text(
                  'Kitu Bitu',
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
                  style: TextStyle(fontSize: 16, color: Colors.white70),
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
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white30),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedLanguage,
                      isExpanded: true,
                      hint: const Text(
                        'Select Language',
                        style: TextStyle(color: Colors.white),
                      ),
                      dropdownColor: const Color(0xFF35205F),
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                      ),
                      items: languages.map((language) {
                        return DropdownMenuItem<String>(
                          value: language['english'],
                          child: Text(
                            language['name']!,
                            style: const TextStyle(color: Colors.white),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedLanguage = value;
                        });
                      },
                    ),
                  ),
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
                    onPressed: selectedLanguage == null
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    WelcomeScreen(language: selectedLanguage!),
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
                  style: TextStyle(color: Colors.white60, fontSize: 12),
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
                  'Welcome to Kitu Bitu',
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
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Stay connected with the people who matter.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 16),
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
  final usernameController = TextEditingController();

  DateTime? selectedDateOfBirth;
  String? selectedGender;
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

    final username = usernameController.text.trim().toLowerCase();
    final usernameRef = db.collection('usernames').doc(username);

    final dateOfBirth = selectedDateOfBirth;
    final gender = selectedGender;

    if (dateOfBirth == null || gender == null) {
      throw StateError('Date of Birth and Gender are required.');
    }

    for (var attempt = 0; attempt < 10; attempt++) {
      final uniqueId = generateUniqueId();
      final publicRef = db.collection('publicProfiles').doc(uniqueId);

      final saved = await db.runTransaction<bool>((transaction) async {
        final usernameSnapshot = await transaction.get(usernameRef);
        final publicSnapshot = await transaction.get(publicRef);
        final privateSnapshot = await transaction.get(privateRef);

        if (usernameSnapshot.exists || publicSnapshot.exists) {
          return false;
        }

        if (privateSnapshot.exists) {
          throw StateError('User profile already exists.');
        }

        final name = nameController.text.trim();
        final createdAt = FieldValue.serverTimestamp();

        transaction.set(privateRef, {
          'uid': user.uid,
          'name': name,
          'email': user.email,
          'uniqueId': uniqueId,
          'username': username,
          'dateOfBirth': Timestamp.fromDate(dateOfBirth),
          'gender': gender,
          'createdAt': createdAt,
        });

        transaction.set(publicRef, {
          'uid': user.uid,
          'uniqueId': uniqueId,
          'username': username,
          'displayName': name,
          'photoUrl': null,
          'createdAt': createdAt,
        });

        transaction.set(usernameRef, {
          'uid': user.uid,
          'username': username,
          'createdAt': createdAt,
        });

        return true;
      });

      if (saved) return uniqueId;
    }

    throw StateError(
      'Username is already taken or a unique ID could not be generated.',
    );
  }

  Future<void> createAccount() async {
    if (!_formKey.currentState!.validate()) return;
    if (selectedDateOfBirth == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your Date of Birth')),
      );
      return;
    }

    if (selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your Gender')),
      );
      return;
    }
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

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ProfilePhotoScreen(
            displayName: nameController.text.trim(),
            uniqueId: uniqueId,
            onContinue: (photo) async {
              if (photo != null) {
                final photoPath = '${user.uid}/profile.jpg';
                final photoBytes = await photo.readAsBytes();

                await Supabase.instance.client.storage
                    .from('user-photos')
                    .uploadBinary(
                      photoPath,
                      photoBytes,
                      fileOptions: FileOptions(
                        contentType: photo.mimeType ?? 'image/jpeg',
                        upsert: true,
                      ),
                    );

                final batch = FirebaseFirestore.instance.batch();

                batch.update(
                  FirebaseFirestore.instance
                      .collection('users')
                      .doc(user.uid),
                  {'photoPath': photoPath},
                );

                batch.update(
                  FirebaseFirestore.instance
                      .collection('publicProfiles')
                      .doc(uniqueId),
                  {'photoPath': photoPath},
                );

                await batch.commit();
              }

              if (!mounted) return;

              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => CompanionSelectionScreen(
                    onContinue: (companion) async {
                      await FirebaseFirestore.instance
                          .collection('users')
                          .doc(user.uid)
                          .update({'companionChoice': companion});

                      if (!mounted) return;

                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (_) => HomeScreen(
                            displayName: nameController.text.trim(),
                            uniqueId: uniqueId,
                            companion: companion,
                          ),
                        ),
                        (route) => false,
                      );
                    },
                  ),
                ),
              );
            },
          ),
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

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } catch (e) {
      final userToRollback = newlyCreatedUser;
      if (userToRollback != null) {
        try {
          await userToRollback.delete();
        } catch (_) {}
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Registration failed: $e')));
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    usernameController.dispose();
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
                  '💜 Join Kitu Bitu',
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
                  controller: usernameController,
                  label: 'Username',
                  icon: Icons.alternate_email,
                ),
                const SizedBox(height: 16),
                _buildField(
                  controller: emailController,
                  label: 'Email Address',
                  icon: Icons.email,
                ),
                const SizedBox(height: 16),

                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: Colors.white24),
                  ),
                  leading: const Icon(
                    Icons.calendar_month,
                    color: Colors.white70,
                  ),
                  title: Text(
                    selectedDateOfBirth == null
                        ? 'Date of Birth'
                        : '${selectedDateOfBirth!.day}/${selectedDateOfBirth!.month}/${selectedDateOfBirth!.year}',
                    style: const TextStyle(color: Colors.white),
                  ),
                  trailing: const Icon(
                    Icons.arrow_drop_down,
                    color: Colors.white70,
                  ),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime(2005, 1, 1),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );

                    if (picked != null) {
                      setState(() {
                        selectedDateOfBirth = picked;
                      });
                    }
                  },
                ),

                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  initialValue: selectedGender,
                  dropdownColor: const Color(0xFF29204F),
                  decoration: InputDecoration(
                    labelText: 'Gender',
                    labelStyle: const TextStyle(color: Colors.white70),
                    prefixIcon: const Icon(
                      Icons.person_outline,
                      color: Colors.white70,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  style: const TextStyle(color: Colors.white),
                  items: const [
                    DropdownMenuItem(value: 'Male', child: Text('Male')),
                    DropdownMenuItem(value: 'Female', child: Text('Female')),
                    DropdownMenuItem(value: 'Other', child: Text('Other')),
                    DropdownMenuItem(
                      value: 'Prefer not to say',
                      child: Text('Prefer not to say'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedGender = value;
                    });
                  },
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginScreen(
                          onCreateAccount: () {
                            Navigator.pop(context);
                          },
                        ),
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
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter $label';
        }
        if (label == 'Email Address' && !value.contains('@')) {
          return 'Please enter a valid email';
        }
        if (label == 'Username') {
          final username = value.trim();

          if (username.length < 4) {
            return 'Username must be at least 4 characters';
          }

          if (!RegExp(r'^[a-z0-9_]+$').hasMatch(username)) {
            return 'Use lowercase letters, numbers and underscore only';
          }
        }
        if (label == 'Password' && value.length < 6) {
          return 'Password must be at least 6 characters';
        }
        if (label == 'Confirm Password' && value != passwordController.text) {
          return 'Passwords do not match';
        }
        return null;
      },
    );
  }
}
