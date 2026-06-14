import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management/get_api/post_provider.dart';

class PostScreen extends ConsumerWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text("Get Api")),
      body: Consumer(
        builder: (context, ref, child) {
          final postList = ref.watch(postProvider);
          return Center(
            child: postList.when(
              skipLoadingOnRefresh: false,
              data: (data) => ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final item = data[index];
                  return Card(
                    child: ListTile(
                      title: Text(item.title),
                      subtitle: Text(item.body),
                    ),
                  );
                },
              ),
              error: (error, stackTrace) => TextButton(
                  onPressed: () {
                    ref.invalidate(postProvider);
                  },
                  child: Text("Error: $error")),
              loading: () => CircularProgressIndicator(),
            ),
          );
        },
      ),
    );
  }
}
