import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetalhesPage extends StatelessWidget {
  final String id;

  const DetalhesPage({required this.id, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalhes do Item $id'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Center(
        child: Text('Detalhes do Item: $id'),
      ),
    );
  }
}
