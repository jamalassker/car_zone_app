class Brand {
  int id;
  String name;
  List<Media>? media;

  Brand({required this.id, required this.name, this.media});

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
    id: json["id"],
    name: json["name"],
    media: List<Media>.from(json["media"] ?? [].map((x) => Media.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}

class Media {
  String url;

  Media({required this.url});

  factory Media.fromJson(Map<String, dynamic> json) => Media(url: json["url"]);

  Map<String, dynamic> toJson() => {"url": url};
}
