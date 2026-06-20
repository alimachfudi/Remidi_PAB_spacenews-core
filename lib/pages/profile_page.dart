import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'register_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future logout(BuildContext context) async {

    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const RegisterPage(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    final uid =
        FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),

      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance
            .collection("users")
            .doc(uid)
            .get(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              !snapshot.data!.exists) {
            return const Center(
              child: Text(
                "Data user tidak ditemukan",
              ),
            );
          }

          final data =
              snapshot.data!.data()
                  as Map<String, dynamic>;

          return SingleChildScrollView(
            padding:
                const EdgeInsets.all(20),

            child: Column(
              children: [

                const CircleAvatar(
                  radius: 60,
                  child: Icon(
                    Icons.person,
                    size: 60,
                  ),
                ),

                const SizedBox(height: 20),

                Card(
                  child: ListTile(
                    leading:
                        const Icon(Icons.badge),
                    title: const Text(
                      "Nama Lengkap",
                    ),
                    subtitle: Text(
                      data["nama"] ?? "-",
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading:
                        const Icon(Icons.email),
                    title: const Text(
                      "Email",
                    ),
                    subtitle: Text(
                      data["email"] ?? "-",
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading:
                        const Icon(Icons.camera_alt),
                    title: const Text(
                      "Instagram",
                    ),
                    subtitle: Text(
                      data["instagram"] ?? "-",
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.red,
                    ),

                    onPressed: () =>
                        logout(context),

                    icon: const Icon(
                      Icons.logout,
                      color: Colors.white,
                    ),

                    label: const Text(
                      "Log Out",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}