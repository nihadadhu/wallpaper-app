import 'package:flutter/material.dart';
import 'package:wallpaper_manager_flutter/wallpaper_manager_flutter.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';



class Fullscreen extends StatefulWidget {
  const Fullscreen({super.key,required this.imageuri});

  final String imageuri;

  @override
  State<Fullscreen> createState() => _FullscreenState();
}

class _FullscreenState extends State<Fullscreen> {

 Future<void> setWallpaper() async {
  try {
    var file =
        await DefaultCacheManager().getSingleFile(widget.imageuri);

    await WallpaperManagerFlutter().setWallpaper(
  file,
  WallpaperManagerFlutter.homeScreen,
);

   
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Wallpaper set successfully")),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error: $e")),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          child: Column(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(widget.imageuri),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              GestureDetector(
              onTap: setWallpaper,
              child: Container(
                height: 50,
                width: double.infinity,
                color: Colors.black,
                alignment: Alignment.center,
                child: const Text(
                  "Set Wallpaper",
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
      ),
    );
  }
}

