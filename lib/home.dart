import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/fullscreen.dart';
import 'package:http/http.dart' as http;

class Wallpaper extends StatefulWidget {
  const Wallpaper({super.key});

  @override
  State<Wallpaper> createState() => _WallpaperState();
}

class _WallpaperState extends State<Wallpaper> {
  List images = [];
  int page = 1;
  @override
  void initState() {
    super.initState();
    fetchApi();
  }

  Future<void> fetchApi() async {
    final response = await http.get(
      Uri.parse("https://api.pexels.com/v1/curated?per_page=80"),
      headers: {"Authorization": "YOUR_API_KEY"},
    );

    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      setState(() {
        images = result["photos"];
      });
    }
  }

  Future<void> loadMore() async {
    setState(() {
      page = page + 1;
    });
    String uri =
        "https://api.pexels.com/v1/curated?per_page=80&page=" + page.toString();
    final response = await http.get(
      Uri.parse(uri),
      headers: {"Authorization": "YOUR_API_KEY"},
    );
    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      setState(() {
        images.addAll(result["photos"]);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
           
            Expanded(
              child: GridView.builder(
                itemCount: images.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 3,
                  childAspectRatio: 2 / 3,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Fullscreen(
                            imageuri: images[index]["src"]["large2x"],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      color: Colors.white,
                      child: Image.network(
                        images[index]["src"]["tiny"],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
      
            GestureDetector(
              onTap: loadMore,
              child: Container(
                height: 50,
                width: double.infinity,
                color: Colors.black,
                alignment: Alignment.center,
                child: const Text(
                  "Load More",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
