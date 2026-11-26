class GameModel {
  final int id;
  final String title;
  final String thumbnail;
  final String genre;
  final String platform;
  final String release_date;

  GameModel(
    this.id,
    this.title,
    this.thumbnail,
    this.genre,
    this.platform,
    this.release_date,
  );

  GameModel.fromJson(Map<String, dynamic> json)
    : id = json['id'],
      title = json['title'],
      thumbnail = json['thumbnail'],
      genre = json['genre'],
      platform = json['platform'],
      release_date = json['release_date'];
}
