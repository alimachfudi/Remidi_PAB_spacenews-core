import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'detail_page.dart';

class NewsDashboard extends StatefulWidget {
  const NewsDashboard({super.key});

  @override
  State<NewsDashboard> createState() =>
      _NewsDashboardState();
}

class _NewsDashboardState
    extends State<NewsDashboard> {
  List articles = [];

  Future getNews() async {
    try {
      final response = await http.get(
        Uri.parse(
          "https://api.spaceflightnewsapi.net/v4/articles/?limit=20",
        ),
      );

      final data =
          jsonDecode(response.body);

      setState(() {
        articles = data["results"];
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    super.initState();
    getNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "SpaceNews Core",
        ),
        centerTitle: true,
      ),

      body: articles.isEmpty
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : Column(
              children: [

                // HEADLINE NEWS
                Container(
                  width: double.infinity,
                  margin:
                      const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius:
                        BorderRadius.circular(
                      15,
                    ),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.all(
                      20,
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "HEADLINE NEWS",
                          style: TextStyle(
                            color:
                                Colors.white,
                            fontSize: 24,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                          height: 15,
                        ),

                        ClipRRect(
                          borderRadius:
                              BorderRadius
                                  .circular(
                            10,
                          ),
                          child:
                              Image.network(
                            articles[0]
                                    [
                                    "image_url"] ??
                                "",
                            height: 180,
                            width:
                                double.infinity,
                            fit: BoxFit.cover,

                            errorBuilder:
                                (
                              context,
                              error,
                              stackTrace,
                            ) {
                              return Container(
                                height: 180,
                                color:
                                    Colors.white,
                                child:
                                    const Center(
                                  child: Icon(
                                    Icons
                                        .newspaper,
                                    size: 60,
                                    color: Colors
                                        .blue,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        Text(
                          articles[0]
                                  [
                                  "title"] ??
                              "",
                          textAlign:
                              TextAlign.center,
                          style:
                              const TextStyle(
                            color:
                                Colors.white,
                            fontSize: 16,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // LIST BERITA
                Expanded(
                  child: ListView.builder(
                    itemCount:
                        articles.length,

                    itemBuilder:
                        (
                      context,
                      index,
                    ) {
                      final article =
                          articles[index];

                      return Card(
                        elevation: 3,
                        margin:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),

                        child: ListTile(
                          leading:
                              ClipRRect(
                            borderRadius:
                                BorderRadius
                                    .circular(
                              8,
                            ),
                            child:
                                Image.network(
                              article[
                                      "image_url"] ??
                                  "",
                              width: 70,
                              height: 70,
                              fit:
                                  BoxFit.cover,

                              errorBuilder:
                                  (
                                context,
                                error,
                                stackTrace,
                              ) {
                                return Container(
                                  width: 70,
                                  height:
                                      70,
                                  color: Colors
                                      .grey
                                      .shade300,
                                  child:
                                      const Icon(
                                    Icons
                                        .newspaper,
                                  ),
                                );
                              },
                            ),
                          ),

                          title: Text(
                            article[
                                    "title"] ??
                                "",
                            maxLines: 2,
                            overflow:
                                TextOverflow
                                    .ellipsis,
                          ),

                          subtitle: Text(
                            article[
                                    "news_site"] ??
                                "",
                          ),

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (_) =>
                                        DetailPage(
                                  news:
                                      article,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}