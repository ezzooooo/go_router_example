import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetailDetailPage extends StatefulWidget {
  const DetailDetailPage({super.key, required this.id});

  final String id;

  @override
  State<DetailDetailPage> createState() => _DetailDetailPageState();
}

class _DetailDetailPageState extends State<DetailDetailPage> {
  @override
  Widget build(BuildContext context) {
    print('Detail Detail Page ${widget.id}');

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop(true); // 수정된 Entity 자체를 만들어서 넘겨줄 수 있음
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text('Detail Detail Page ${widget.id}'),
      ),
      body: Center(child: Text('Detail Detail Page ${widget.id}')),
    );
  }
}
