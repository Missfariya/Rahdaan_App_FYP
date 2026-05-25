import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditProfileScreen extends StatefulWidget {
  static const routeName = '/edit-profile';

  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final categoryController = TextEditingController();
  final locationController = TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // 🔥 LOAD EXISTING DATA
  Future<void> loadData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final doc = await FirebaseFirestore.instance
          .collection('providers')
          .doc(user.uid)
          .get();

      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;

        nameController.text = data['name'] ?? "";
        phoneController.text = data['phone'] ?? "";
        categoryController.text = data['category'] ?? "";
        locationController.text = data['location'] ?? "";
      }
    } catch (e) {
      debugPrint("Load Error: $e");
    }

    if (mounted) setState(() {});
  }

  // 🔥 UPDATE PROFILE
  Future<void> updateProfile() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User not logged in")),
      );
      return;
    }

    if (!_formKey.currentState!.validate()) return;

    try {
      setState(() => isLoading = true);

      await FirebaseFirestore.instance
          .collection('providers')
          .doc(user.uid)
          .set({
        "name": nameController.text.trim(),
        "phone": phoneController.text.trim(),
        "category": categoryController.text.trim(),
        "location": locationController.text.trim(),
        "isOnline": true,
        "updatedAt": FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (!mounted) return;

      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile Updated Successfully")),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    categoryController.dispose();
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final gold = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              // 🔥 HEADER
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primary, gold],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Icon(Icons.edit, color: Colors.white, size: 40),
                ),
              ),

              const SizedBox(height: 20),

              // 👤 NAME
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Full Name"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter your name" : null,
              ),

              const SizedBox(height: 15),

              // 📞 PHONE
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: "Phone"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter phone number" : null,
              ),

              const SizedBox(height: 15),

              // 🧵 CATEGORY
              TextFormField(
                controller: categoryController,
                decoration:
                    const InputDecoration(labelText: "Service Category"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter category" : null,
              ),

              const SizedBox(height: 15),

              // 📍 LOCATION
              TextFormField(
                controller: locationController,
                decoration: const InputDecoration(labelText: "Location"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter location" : null,
              ),

              const SizedBox(height: 25),

              // 🔥 SAVE BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : updateProfile,
                  child: isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2),
                        )
                      : const Text("Save Changes"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}