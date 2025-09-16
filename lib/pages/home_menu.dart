import 'package:flutter/material.dart';
import 'package:foodie_app/pages/grid_page.dart';
import 'package:foodie_app/pages/highlight_page.dart';
import 'package:foodie_app/pages/list_page.dart';

// Leeg skelet voor nu; we vullen dit in Stap 3
class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Foodie - Menu')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Kies een demo',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.list),
              label: const Text('Lijst (Row / Column / Expanded)'),
              onPressed: () {
                //Navigator gebruiken
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ListPage()),
                );
              },
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.grid_view),
              label: const Text('Grid (GridView + LayoutBuilder)'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GridPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
