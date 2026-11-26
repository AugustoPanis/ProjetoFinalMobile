import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:projeto_final_mobile/controller/game_controller.dart';
import '../components/game_card.dart';
import 'game_detail_page.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<GameController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: Obx(() {
        if (c.favorites.isEmpty) {
          return const Center(
            child: Text('Você ainda não favoritou nenhum jogo'),
          );
        }
        return ListView.builder(
          itemCount: c.favorites.length,
          itemBuilder: (_, i) {
            final game = c.favorites[i];
            return Dismissible(
              key: ValueKey(game.id),
              direction: DismissDirection.endToStart,
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (_) => c.toggleFavorite(game),
              child: GameCard(
                game: game,
                onTap: () => Get.to(() => GameDetailPage(game: game)),
              ),
            );
          },
        );
      }),
    );
  }
}