class Property {
  final int id;
  final String title;
  final int price;
  final String location;
  final int bedrooms;
  final int bathrooms;
  final int areaSqft;
  final String imageUrl;
  final List<String> galleryImages;
  final String videoUrl;   // 👈 Added field

  Property({
    required this.id,
    required this.title,
    required this.price,
    required this.location,
    required this.bedrooms,
    required this.bathrooms,
    required this.areaSqft,
    required this.imageUrl,
    required this.galleryImages,
    required this.videoUrl,   // 👈 Added
  });

  factory Property.fromJson(Map<String, dynamic> json) {
    return Property(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      location: json['location'],
      bedrooms: json['bedrooms'],
      bathrooms: json['bathrooms'],
      areaSqft: json['area_sqft'],
      imageUrl: json['image_url'],
      galleryImages: (json['gallery_images'] as String).split('|'),
      videoUrl: json['video_url'],   // 👈 Added
    );
  }
}
