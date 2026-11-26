import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:projeto_final_mobile/controller/game_controller.dart';

import '../components/game_card.dart';
import 'game_detail_page.dart';
import 'favorite_page.dart';

class GameListPage extends StatelessWidget {
  const GameListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(GameController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jogos Gratuitos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Get.to(() => const FavoritePage()),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => c.loadGames(),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: c.search,
              decoration: const InputDecoration(
                hintText: 'Buscar jogo pelo nome',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (c.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              if (c.errorMessage.isNotEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(c.errorMessage.value),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => c.loadGames(),
                        child: const Text('Tentar novamente'),
                      ),
                    ],
                  ),
                );
              }
              if (c.filteredGames.isEmpty) {
                return const Center(child: Text('Nenhum jogo encontrado'));
              }
              return ListView.builder(
                itemCount: c.filteredGames.length,
                itemBuilder: (_, i) {
                  final game = c.filteredGames[i];
                  return GameCard(
                    game: game,
                    onTap: () {
                      Get.to(() => GameDetailPage(game: game));
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
