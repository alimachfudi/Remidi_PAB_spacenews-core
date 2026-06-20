import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DetailPage extends StatefulWidget {
  final dynamic news;

  const DetailPage({
    super.key,
    required this.news,
  });

  @override
  State<DetailPage> createState() =>
      _DetailPageState();
}

class _DetailPageState
    extends State<DetailPage> {

  bool isFavorite = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    checkFavorite();
  }

  Future checkFavorite() async {

    final doc =
        await FirebaseFirestore.instance
            .collection("favorites")
            .doc(
              widget.news["id"].toString(),
            )
            .get();

    if (doc.exists) {
      setState(() {
        isFavorite = true;
      });
    }
  }

  Future addFavorite() async {

    if (isFavorite) return;

    setState(() {
      isLoading = true;
    });

    await FirebaseFirestore.instance
        .collection("favorites")
        .doc(
          widget.news["id"].toString(),
        )
        .set({
      "articleId":
          widget.news["id"],
      "title":
          widget.news["title"],
      "news_site":
          widget.news["news_site"],
      "image_url":
          widget.news["image_url"],
      "summary":
          widget.news["summary"],
    });

    setState(() {
      isFavorite = true;
      isLoading = false;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          "Berhasil ditambahkan ke Favorite",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail News",
        ),
        actions: [
          IconButton(
            onPressed:
                isLoading
                    ? null
                    : addFavorite,
            icon: Icon(
              Icons.favorite,
              color: isFavorite
                  ? Colors.red
                  : Colors.grey,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Image.network(
              widget.news["image_url"],
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            Padding(
              padding:
                  const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    widget.news["title"],
                    style:
                        const TextStyle(
                      fontSize: 24,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Text(
                    "Media : ${widget.news["news_site"]}",
                    style:
                        const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  const Text(
                    "Summary",
                    style:
                        TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Text(
                    widget.news["summary"],
                    style:
                        const TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}