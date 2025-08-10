// profile_screen.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController courseCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nameCtrl.text = prefs.getString("name") ?? "Mohammed";
      emailCtrl.text = prefs.getString("email") ?? "mohammed@example.com";
      phoneCtrl.text = prefs.getString("phone") ?? "9999999999";
      courseCtrl.text = prefs.getString("course") ?? "Computer Science";
    });
  }

  Future<void> _saveProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", nameCtrl.text);
    await prefs.setString("email", emailCtrl.text);
    await prefs.setString("phone", phoneCtrl.text);
    await prefs.setString("course", courseCtrl.text);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile updated successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: "Email")),
            TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: "Phone")),
            TextField(controller: courseCtrl, decoration: const InputDecoration(labelText: "Course")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _saveProfile, child: const Text("Update Profile")),
          ],
        ),
      ),
    );
  }
}
