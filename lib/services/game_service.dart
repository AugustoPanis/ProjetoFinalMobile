import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/game_model.dart';
import '../models/game_detail_model.dart';


class GameService {
  static const String _baseUrl = 'https://www.freetogame.com/api';

  Future<List<GameModel>> fetchGames({
    String? category,
    String? platform,
    String? sortBy,
  }) async {
    final params = <String, String>{
      if (category != null) 'category': category,
      if (platform != null) 'platform': platform,
      if (sortBy != null) 'sort-by': sortBy,
    };

    final uri = Uri.parse('$_baseUrl/games').replace(queryParameters: params.isEmpty ? null : params);

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Erro HTTP ${response.statusCode}');
    }

    final decoded = json.decode(response.body);
    if (decoded is! List) {
      throw Exception('Resposta inválida da API');
    }

    return decoded.map((e) => GameModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<GameDetailModel> fetchGameDetail(int id) async {
    final uri = Uri.parse('$_baseUrl/game').replace(queryParameters: {'id': '$id'});
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Erro HTTP ${response.statusCode}');
    }

    final decoded = json.decode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw Exception('Resposta inválida da API');
    }
    return GameDetailModel.fromJson(decoded);
  }
}