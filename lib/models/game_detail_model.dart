class GameDetailModel {
  final int id;
  final String title;
  final String thumbnail;
  final String description;
  final String genre;
  final String platform;
  final String publisher;
  final String developer;
  final String releaseDate;
  final String gameUrl;
  final SystemRequirements? requirements;

  GameDetailModel({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.description,
    required this.genre,
    required this.platform,
    required this.publisher,
    required this.developer,
    required this.releaseDate,
    required this.gameUrl,
    this.requirements,
  });

  factory GameDetailModel.fromJson(Map<String, dynamic> json) => GameDetailModel(
    id: json['id'],
    title: json['title'] ?? '',
    thumbnail: json['thumbnail'] ?? '',
    description: json['description'] ?? '',
    genre: json['genre'] ?? '',
    platform: json['platform'] ?? '',
    publisher: json['publisher'] ?? '',
    developer: json['developer'] ?? '',
    releaseDate: json['release_date'] ?? '',
    gameUrl: json['game_url'] ?? '',
    requirements: json['minimum_system_requirements'] != null
        ? SystemRequirements.fromJson(json['minimum_system_requirements'])
        : null,
  );
}

class SystemRequirements {
  final String os;
  final String processor;
  final String memory;
  final String graphics;
  final String storage;

  SystemRequirements({
    required this.os,
    required this.processor,
    required this.memory,
    required this.graphics,
    required this.storage,
  });

  factory SystemRequirements.fromJson(Map<String, dynamic> json) => SystemRequirements(
    os: json['os'] ?? '-',
    processor: json['processor'] ?? '-',
    memory: json['memory'] ?? '-',
    graphics: json['graphics'] ?? '-',
    storage: json['storage'] ?? '-',
  );
}