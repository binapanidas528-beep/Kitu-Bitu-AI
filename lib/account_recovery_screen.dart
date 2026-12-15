import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'companion_selection_screen.dart';
import 'home_screen.dart';

class AccountRecoveryScreen extends StatefulWidget {
  final User user;

  const AccountRecoveryScreen({super.key, required this.user});

  @override
  State<AccountRecoveryScreen> createState() => _AccountRecoveryScreenState();
}

class _AccountRecoveryScreenState extends State<AccountRecoveryScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final usernameController = TextEditingController();

  DateTime? selectedDateOfBirth;
  String? selectedGender;
  bool isLoading = false;

  String generateUniqueId() {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = math.Random.secure();

    final suffix = List.generate(
      6,
      (_) => characters[random.nextInt(characters.length)],
    ).join();

    return 'KBA-$suffix';
  }

  Future<String> recoverProfile() async {
    final db = FirebaseFirestore.instance;
    final uid = widget.user.uid;

    final privateRef = db.collection('users').doc(uid);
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

      final result = await db.runTransaction<String>((transaction) async {
        final privateSnapshot = await transaction.get(privateRef);
        final usernameSnapshot = await transaction.get(usernameRef);
        final publicSnapshot = await transaction.get(publicRef);

        if (privateSnapshot.exists) {
          return 'profile_exists';
        }

        if (usernameSnapshot.exists) {
          return 'username_exists';
        }

        if (publicSnapshot.exists) {
          return 'id_exists';
        }

        final name = nameController.text.trim();
        final createdAt = FieldValue.serverTimestamp();

        transaction.set(privateRef, {
          'uid': uid,
          'name': name,
          'email': widget.user.email,
          'uniqueId': uniqueId,
          'username': username,
          'dateOfBirth': Timestamp.fromDate(dateOfBirth),
          'gender': gender,
          'createdAt': createdAt,
        });

        transaction.set(publicRef, {
          'uid': uid,
          'uniqueId': uniqueId,
          'username': username,
          'displayName': name,
          'photoUrl': null,
          'createdAt': createdAt,
        });

        transaction.set(usernameRef, {
          'uid': uid,
          'username': username,
          'createdAt': createdAt,
        });

        return 'saved';
      });

      if (result == 'saved') return uniqueId;

      if (result == 'profile_exists') {
        throw StateError(
          'Your profile already exists. Please try logging in again.',
        );
      }

      if (result == 'username_exists') {
        throw StateError(
          'This username is already taken. Please choose another.',
        );
      }
    }

    throw StateError('Could not generate a unique KBA ID. Please try again.');
  }

  Future<void> submitRecovery() async {
    if (!_formKey.currentState!.validate()) return;

    if (selectedDateOfBirth == null || selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select your Date of Birth and Gender.'),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final uniqueId = await recoverProfile();
      final recoveredName = nameController.text.trim();
      final recoveredUid = widget.user.uid;

      await widget.user.updateDisplayName(recoveredName);

      if (!mounted) return;

      final navigator = Navigator.of(context);

      navigator.pushReplacement(
        MaterialPageRoute(
          builder: (_) => CompanionSelectionScreen(
            onContinue: (companion) async {
              await FirebaseFirestore.instance
                  .collection('users')
                  .doc(recoveredUid)
                  .update({'companionChoice': companion});

              if (!navigator.mounted) return;

              navigator.pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (_) => HomeScreen(
                    displayName: recoveredName,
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
    } on FirebaseException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Recovery failed (${e.code}): ${e.message ?? 'Please try again.'}',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Recovery failed: $e')));
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    super.dispose();
  }

  InputDecoration fieldDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: Colors.white70),
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.08),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101126),
      appBar: AppBar(
        title: const Text('Recover Existing Account'),
        backgroundColor: const Color(0xFF292C65),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.account_circle_outlined,
                  size: 65,
                  color: Color(0xFFAA98FF),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Recover Your Kitu Bitu Account',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Enter your profile details to restore access to your existing account.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 24),
                Text(
                  'Signed in as: ${widget.user.email ?? 'Unknown email'}',
                  style: const TextStyle(color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 22),
                TextFormField(
                  controller: nameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: fieldDecoration('Full Name', Icons.person),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your Full Name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: usernameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: fieldDecoration(
                    'Username',
                    Icons.alternate_email,
                  ),
                  validator: (value) {
                    final username = value?.trim() ?? '';

                    if (username.length < 4) {
                      return 'Username must be at least 4 characters';
                    }

                    if (!RegExp(r'^[a-z0-9_]+$').hasMatch(username)) {
                      return 'Use lowercase letters, numbers and underscore only';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: const BorderSide(color: Colors.white24),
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
                  onTap: isLoading
                      ? null
                      : () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2005, 1, 1),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );

                          if (picked != null && mounted) {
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
                  decoration: fieldDecoration('Gender', Icons.person_outline),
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
                  onChanged: isLoading
                      ? null
                      : (value) {
                          setState(() {
                            selectedGender = value;
                          });
                        },
                ),
                const SizedBox(height: 26),
                SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : submitRecovery,
                    child: isLoading
                        ? const CircularProgressIndicator()
                        : const Text(
                            'Recover My Account',
                            style: TextStyle(fontSize: 17),
                          ),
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
