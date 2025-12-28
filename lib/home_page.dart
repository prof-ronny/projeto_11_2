import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          final itemId = index + 1;
          return ListTile(
            title: Text('Item $itemId'),
            onTap: () => context.go('/detalhes/$itemId'),
          );
        },
      ),
    );
  }
}
