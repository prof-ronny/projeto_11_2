import 'package:flutter/material.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 100),
            SizedBox(height: 16),
            Text('Página de Perfil', style: TextStyle(fontSize: 24)),
            ElevatedButton(
              onPressed: () => {
                // Ação de editar perfil (pode ser implementada)
              },
              child: Text('Editar Perfil'),
            ),
          ],
        ),
      ),
    );
  }
}
