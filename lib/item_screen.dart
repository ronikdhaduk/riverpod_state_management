import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management/item_provider.dart';

class ItemScreen extends ConsumerWidget {
  const ItemScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(itemProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Item"),
        automaticallyImplyLeading: false,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(itemProvider.notifier).addItem("add Item");
        },
        child: Icon(Icons.add),
      ),
      body: item.isEmpty
          ? Center(
              child: Text("No data found!"),
            )
          : ListView.builder(
              itemCount: item.length,
              itemBuilder: (context, index) {
                final itemDetails = item[index];
                return ListTile(
                  title: Text(itemDetails.name),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          onPressed: () {
                            ref.read(itemProvider.notifier).updateItem(itemDetails.id, "edit Item");
                          },
                          icon: Icon(Icons.edit)),
                      SizedBox(
                        width: 5,
                      ),
                      IconButton(
                          onPressed: () {
                            ref.read(itemProvider.notifier).deleteItem(itemDetails.id);
                          },
                          icon: Icon(Icons.delete)),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
