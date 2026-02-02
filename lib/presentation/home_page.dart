import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_example/routes/app_routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    print('Home Page');

    return Scaffold(
      body: Center(child: Text('Home Page')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          context.goNamed(
            AppRoutes.DetailDetailPage.name,
            pathParameters: {'id': '1', 'id2': '1'},
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
