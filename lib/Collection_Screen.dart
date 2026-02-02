import 'package:assign/Collection_Model.dart';
import 'package:flutter/material.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  int expandedIndex = -1;

  final List<CollectionModel> collections = [
    CollectionModel(
      title: "Travels",
      images: List.generate(
        20,
        (index) => "https://picsum.photos/200/200?random=${index + 19}",
      ),
    ),
    CollectionModel(
      title: "Nature",
      images: List.generate(
        20,
        (index) => "https://picsum.photos/200/200?random=${index + 19}",
      ),
    ),
    CollectionModel(
      title: "Sport",
      images: List.generate(
        20,
        (index) => "https://picsum.photos/200/200?random=${index + 19}",
      ),
    ),
    CollectionModel(
      title: "Earth",
      images: List.generate(
        20,
        (index) => "https://picsum.photos/200/200?random=${index + 19}",
      ),
    ),

    CollectionModel(
      title: "Animals",
      images: List.generate(
        20,
        (index) => "https://picsum.photos/200/200?random=${index + 19}",
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "Harsh galleries",
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontSize: 40,
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: Colors.transparent,

        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.only(top: 150),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 26, 40, 95),
              const Color.fromARGB(255, 22, 35, 86),
              const Color.fromARGB(255, 19, 31, 81),
            ],
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: collections.length,
                itemBuilder: (context, index) {
                  final isExpanded = expandedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        expandedIndex = isExpanded ? -1 : index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(0, 154, 186, 216),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(
                              255,
                              255,
                              255,
                              255,
                            ).withValues(),
                            blurRadius: 1,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              SizedBox(width: 150),
                              Text(
                                collections[index].title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              SizedBox(width: 100),
                              Icon(
                                isExpanded
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                              ),
                            ],
                          ),

                          const SizedBox(height: 30),

                          SizedBox(
                            height: 70,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: collections[index].images.length > 3
                                  ? 4
                                  : collections[index].images.length,
                              itemBuilder: (context, imgIndex) {
                                if (imgIndex == 3 &&
                                    collections[index].images.length > 4) {
                                  final remaining =
                                      collections[index].images.length - 3;

                                  return Wrap(
                                    children: [
                                      imageBox(
                                        collections[index].images[imgIndex],
                                      ),
                                      Container(
                                        width: 70,
                                        height: 70,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(
                                            157,
                                            0,
                                            0,
                                            0,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          "+$remaining",
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                return imageBox(
                                  collections[index].images[imgIndex],
                                );
                              },
                            ),
                          ),

                          AnimatedCrossFade(
                            duration: const Duration(milliseconds: 300),
                            crossFadeState: isExpanded
                                ? CrossFadeState.showSecond
                                : CrossFadeState.showFirst,
                            firstChild: const SizedBox(),
                            secondChild: Column(
                              children: collections[index].images.map((img) {
                                return Padding(
                                  padding: const EdgeInsets.only(top: 20),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      img,
                                      height: 150,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget imageBox(String url) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(url, width: 70, height: 70, fit: BoxFit.cover),
      ),
    );
  }
}
