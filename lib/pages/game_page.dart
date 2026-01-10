import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Energy Clicker'),
        actions: [
          IconButton(
            tooltip: "Reset",
            icon: const Icon(Icons.refresh),
            onPressed: () => _confirmReset(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // --- SCORE ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Salut ${game.playerName}',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Canettes : ${game.score}',
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: [
                        Chip(label: Text("Caféine/clic : ${game.clickValue}")),
                        Chip(
                            label:
                                Text("Boissons : ${game.totalManualClicks}")),
                        Chip(label: Text("Frigos : ${game.autoClickers}")),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // --- CLIC ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: game.manualClick,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 16),
                      ),
                      child: const Text(
                        'BOIRE',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Auto : +${game.autoPointsPerTick} toutes les ${game.autoTickSeconds}s",
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // --- BOUTIQUE ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      "Boutique",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed:
                          game.canUpgradeClick() ? game.upgradeClick : null,
                      child: Text(
                        "Caféine (+1) - ${game.clickUpgradeCost}",
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed:
                          game.canBuyAutoClicker() ? game.buyAutoClicker : null,
                      child: Text(
                        "Acheter frigo auto - ${game.autoClickerCost}",
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "1 frigo = +1 canette toutes les 5 secondes.\nLe prix augmente à chaque achat.",
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmReset(BuildContext context) {
    final game = context.read<GameProvider>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Réinitialiser ?"),
        content:
            const Text("Les canettes, upgrades et frigos seront remis à zéro."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () {
              game.resetGame();
              Navigator.pop(ctx);
            },
            child: const Text("Reset"),
          ),
        ],
      ),
    );
  }
}
