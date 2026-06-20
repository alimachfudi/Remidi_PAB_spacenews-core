import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite"),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("favorites")
            .snapshots(),
        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada artikel favorite",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          final favorites =
              snapshot.data!.docs;

          return ListView.builder(
            itemCount: favorites.length,

            itemBuilder: (context, index) {

              final data =
                  favorites[index].data()
                      as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),

                child: ListTile(
                  leading: const Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),

                  title: Text(
                    data["title"] ?? "",
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                  ),

                  subtitle: Text(
                    data["news_site"] ?? "",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}