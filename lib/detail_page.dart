import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:real_estate_poc/property.dart';
import 'package:real_estate_poc/video_player_page.dart';

class DetailPage extends StatelessWidget {
  final Property property;

  const DetailPage({required this.property, Key? key}) : super(key: key);

  void playFullScreenVideo(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoPlayerPage(videoUrl: property.videoUrl),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(property.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -----------------------
            // Gallery Images (SAFE)
            // -----------------------
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: property.galleryImages.length,
                itemBuilder: (context, index) {
                  final imageUrl = property.galleryImages[index];

                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: (imageUrl == null || imageUrl.isEmpty)
                        ? Container(
                            width: 300,
                            height: 200,
                            color: Colors.grey[300],
                            child: const Icon(Icons.image_not_supported,
                                size: 40, color: Colors.grey),
                          )
                        : CachedNetworkImage(
                            imageUrl: imageUrl,
                            width: 300,
                            height: 200,
                            fit: BoxFit.cover,

                            // Placeholder while loading
                            placeholder: (context, url) => Container(
                              width: 300,
                              height: 200,
                              color: Colors.grey[200],
                            ),

                            // When failed (404, invalid URL, etc.)
                            errorWidget: (context, url, error) => Container(
                              width: 300,
                              height: 200,
                              color: Colors.grey[300],
                              child: const Icon(Icons.broken_image,
                                  size: 40, color: Colors.grey),
                            ),
                          ),
                  );
                },
              ),
            ),

            // -----------------------
            // Play Video Button
            // -----------------------
            if (property.videoUrl.isNotEmpty)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ElevatedButton.icon(
                  onPressed: () => playFullScreenVideo(context),
                  icon: const Icon(Icons.play_circle_fill),
                  label: const Text("Play Property Video"),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                ),
              ),

            // -----------------------
            // Property Details
            // -----------------------
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property.title,
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "\$${property.price}",
                    style:
                        const TextStyle(fontSize: 20, color: Colors.green),
                  ),
                  const SizedBox(height: 8),
                  Text("Location: ${property.location}"),
                  Text("Bedrooms: ${property.bedrooms}"),
                  Text("Bathrooms: ${property.bathrooms}"),
                  Text("Area: ${property.areaSqft} sqft"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
