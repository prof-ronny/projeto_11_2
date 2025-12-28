import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'home_page.dart';
import 'perfil_page.dart';
import 'detalhes_page.dart';

_getIndex(String uri) {
  if (uri.startsWith('/perfil')) {
    return 1;
  }
  return 0;
}

final GoRouter appRouter = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Mini App Flutter'),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _getIndex(state.uri.toString()),
            onTap: (index) {
              switch (index) {
                case 0:
                  context.go('/');
                  break;
                case 1:
                  context.go('/perfil');
                  break;
              }
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person), label: 'Perfil'),
            ],
          ),
          body: child,
        );
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/perfil',
          builder: (context, state) => const PerfilPage(),
        ),
        GoRoute(
          path: '/detalhes/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return DetalhesPage(id: id);
          },
        ),
      ],
    ),
  ],
);

void main() {
  // Com go_router você inicializa o app usando MaterialApp.router
  runApp(MyApp(router: appRouter));
}

class MyApp extends StatelessWidget {
  final GoRouter router;
  const MyApp({required this.router, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Exemplo go_router',
      routerConfig: router,
      // Opções extras (tema, localizations, etc.) seguem normalmente
    );
  }
}
