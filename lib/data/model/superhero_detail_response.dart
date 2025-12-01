class SuperheroDetailResponse {
  final String name;
  final String id;
  final String url;

  SuperheroDetailResponse({
    required this.name,
    required this.id,
    required this.url,
  });

  factory SuperheroDetailResponse.fromJson(Map<String, dynamic> json) {
    return SuperheroDetailResponse(
      name: json["name"],
      id: json["id"],
      url: json["image"]["url"],
    );
  }
}
