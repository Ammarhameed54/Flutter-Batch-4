

class Photo {
 final String description;
 final String name;
 final String image; 
  Photo({
    required this.description,
    required this.name,
    required this.image,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'name': name,
      'image': image,
    };
  }

  factory Photo.fromMap(Map<String, dynamic> map) {
    return Photo(
      description: map['description'] ?? "No Description",
      name: map['user']['name'] ?? "No user",
      image: map['urls']['regular'] ?? "NO Image",
    );
  }
}
