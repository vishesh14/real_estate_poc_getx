import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:real_estate_poc/api_service.dart';
import 'package:real_estate_poc/detail_page.dart';
import 'package:real_estate_poc/property.dart';
import 'package:real_estate_poc/realtime_sync.dart';

class HomePage extends StatefulWidget {
  final String roomCode;
  const HomePage({super.key, required this.roomCode});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  List<Property> properties = [];
  List<Property> filteredProperties = [];
  bool isLoading = true;
  String searchQuery = "";

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProperties();
    realtimeSync.joinRoom(widget.roomCode);

    // Receive realtime search updates
    realtimeSync.setSearchListener((text) {
      searchController.text = text;
      filterProperties(text);
    });
  }

  void loadProperties() async {
    try {
      final data = await fetchProperties();
      setState(() {
        properties = data;
        filteredProperties = data;
        isLoading = false;
      });
    } catch (e) {
      print(e);
    }
  }

  void filterProperties(String query) {
    final filtered = properties
        .where((p) =>
            p.title.toLowerCase().contains(query.toLowerCase()) ||
            p.location.toLowerCase().contains(query.toLowerCase()))
        .toList();

    setState(() {
      filteredProperties = filtered;
      searchQuery = query;
    });

    // Send to other users in the same room
    realtimeSync.sendSearch(query);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // required for AutomaticKeepAliveClientMixin

    // Responsive crossAxisCount
    int crossAxis = MediaQuery.of(context).size.width > 900 ? 3 : 2;

    return Scaffold(
      appBar: AppBar(title: Text("Properties (Room: ${widget.roomCode})")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Search bar
                Padding(
                  padding: EdgeInsets.all(8),
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: "Search by title or location",
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onChanged: (text) => filterProperties(text),
                  ),
                ),

                // Grid of properties
                Expanded(
                  child: GridView.builder(
                    padding: EdgeInsets.all(10),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxis,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: filteredProperties.length,
                    itemBuilder: (context, index) {
                      final item = filteredProperties[index];
                      final imageUrl = item.imageUrl;
                      bool isFav = false;

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailPage(property: item),
                            ),
                          );
                        },

                        // Entry animation
                        child: TweenAnimationBuilder(
                          tween: Tween<double>(begin: 0.9, end: 1.0),
                          duration: Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                          builder: (context, scale, child) {
                            return Transform.scale(scale: scale, child: child);
                          },

                          // Responsive tile
                          child: AspectRatio(
                            aspectRatio: 0.75,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 8,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Image + Favorite icon
                                  Expanded(
                                    flex: 6,
                                    child: Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(16)),
                                          child: (imageUrl.isEmpty)
                                              ? Container(
                                                  color: Colors.grey[300],
                                                  child: Icon(
                                                    Icons.image_not_supported,
                                                    size: 40,
                                                    color: Colors.grey,
                                                  ),
                                                )
                                              : CachedNetworkImage(
                                                  imageUrl: imageUrl,
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  fit: BoxFit.cover,
                                                  placeholder: (context, url) =>
                                                      Shimmer.fromColors(
                                                    baseColor: Colors.grey[300]!,
                                                    highlightColor:
                                                        Colors.grey[100]!,
                                                    child: Container(
                                                      color: Colors.grey[300],
                                                    ),
                                                  ),
                                                  errorWidget:
                                                      (context, url, error) =>
                                                          Container(
                                                    color: Colors.grey[300],
                                                    child: Icon(
                                                      Icons.broken_image,
                                                      size: 40,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                ),
                                        ),

                                        Positioned(
                                          top: 10,
                                          right: 10,
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                isFav = !isFav;
                                              });
                                            },
                                            child: Container(
                                              padding: EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                color: Colors.black45,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Icon(
                                                isFav
                                                    ? Icons.favorite
                                                    : Icons.favorite_border,
                                                color: Colors.white,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Details section
                                  Expanded(
                                    flex: 4,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 6),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          SizedBox(height: 2),
                                          Text(
                                            item.location,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600]),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            "\$${item.price}",
                                            style: TextStyle(
                                                fontSize: 15,
                                                color: Colors.green[700],
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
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
