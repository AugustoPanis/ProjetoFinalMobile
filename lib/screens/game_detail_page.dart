import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:projeto_final_mobile/controller/game_controller.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/game_model.dart';

class GameDetailPage extends StatefulWidget {
  final GameModel game;
  const GameDetailPage({super.key, required this.game});

  @override
  State<GameDetailPage> createState() => _GameDetailPageState();
}

class _GameDetailPageState extends State<GameDetailPage> {
  final c = Get.find<GameController>();

  @override
  void initState() {
    super.initState();
    c.loadDetail(widget.game.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.game.title),
        actions: [
          Obx(() => IconButton(
            icon: Icon(
              c.isFavorite(widget.game.id) ? Icons.favorite : Icons.favorite_border,
              color: c.isFavorite(widget.game.id) ? Colors.red : null,
            ),
            onPressed: () => c.toggleFavorite(widget.game),
          )),
        ],
      ),
      body: Obx(() {
        if (c.isLoadingDetail.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (c.detailError.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(c.detailError.value),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => c.loadDetail(widget.game.id),
                  child: const Text('Tentar novamente'),
                ),
              ],
            ),
          );
        }
        final d = c.gameDetail.value;
        if (d == null) return const SizedBox();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                d.thumbnail,
                width: double.infinity,
                fit: BoxFit.cover,
                webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                errorBuilder: (_, __, ___) =>
                const SizedBox(height: 150, child: Icon(Icons.broken_image)),
              ),
              const SizedBox(height: 12),
              Text(d.title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(d.description),
              const Divider(height: 24),
              Text('Gênero: ${d.genre}'),
              Text('Plataforma: ${d.platform}'),
              Text('Desenvolvedora: ${d.developer}'),
              Text('Publicadora: ${d.publisher}'),
              Text('Lançamento: ${d.releaseDate}'),
              const Divider(height: 24),
              Text('Requisitos mínimos', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              if (d.requirements == null)
                const Text('Não informado')
              else ...[
                Text('SO: ${d.requirements!.os}'),
                Text('Processador: ${d.requirements!.processor}'),
                Text('Memória: ${d.requirements!.memory}'),
                Text('Placa de vídeo: ${d.requirements!.graphics}'),
                Text('Armazenamento: ${d.requirements!.storage}'),
              ],
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.open_in_new),
                label: const Text('Acessar jogo'),
                onPressed: () => launchUrl(Uri.parse(d.gameUrl)),
              ),
            ],
          ),
        );
      }),
    );
  }
}