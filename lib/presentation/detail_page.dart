import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_example/routes/app_routes.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.id});

  final String id;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    print('Detail Page ${widget.id}');

    return Scaffold(
      appBar: AppBar(title: Text('Detail Page ${widget.id}')),
      body: Center(child: Text('Detail Page ${widget.id}')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.goNamed(
            AppRoutes.DetailDetailPage.name,
            pathParameters: {'id': widget.id, 'id2': '2'},
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
