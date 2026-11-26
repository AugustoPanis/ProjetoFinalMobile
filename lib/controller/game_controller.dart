import 'package:get/get.dart';
import '../models/game_model.dart';
import '../services/game_service.dart';
import '../models/game_detail_model.dart';


class GameController extends GetxController {
  final GameService _service = GameService();

  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final allGames = <GameModel>[].obs;
  final filteredGames = <GameModel>[].obs;
  final searchText = ''.obs;
  final isLoadingDetail = false.obs;
  final detailError = ''.obs;
  final gameDetail = Rxn<GameDetailModel>();
  final favorites = <GameModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadGames();
  }


  Future<void> loadDetail(int id) async {
    isLoadingDetail.value = true;
    detailError.value = '';
    gameDetail.value = null;
    try {
      gameDetail.value = await _service.fetchGameDetail(id);
    } catch (e) {
      detailError.value = 'Falha ao carregar detalhes';
      Get.snackbar('Erro', e.toString());
    } finally {
      isLoadingDetail.value = false;
    }
  }

  bool isFavorite(int id) => favorites.any((g) => g.id == id);

  void toggleFavorite(GameModel game) {
    if (isFavorite(game.id)) {
      favorites.removeWhere((g) => g.id == game.id);
      Get.snackbar('Favoritos', '${game.title} removido');
    } else {
      favorites.add(game);
      Get.snackbar('Favoritos', '${game.title} adicionado');
    }
  }

  Future<void> loadGames({String? category, String? platform, String? sortBy}) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      allGames.value = await _service.fetchGames(
        category: category,
        platform: platform,
        sortBy: sortBy,
      );
      search(searchText.value);
    } catch (e) {
      errorMessage.value = 'Falha ao carregar jogos';
      Get.snackbar('Erro', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void search(String text) {
    searchText.value = text;
    final q = text.toLowerCase();
    filteredGames.value = q.isEmpty
        ? List.of(allGames)
        : allGames.where((g) => g.title.toLowerCase().contains(q)).toList();
  }
}