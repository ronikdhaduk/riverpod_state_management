import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management/favourite%20app/favourite_provider.dart';

class FavouriteScreen extends ConsumerWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favouriteList = ref.watch(favouriteProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("CRUD with RiverPod"),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value){
              ref.read(favouriteProvider.notifier).favourite(value);
            },
            itemBuilder: (context) {
            return [
              PopupMenuItem(value: "All", child: Text("All"),),
              PopupMenuItem(value: "Favourite", child: Text("Favourite"),),
            ];
          },)
        ],
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              onChanged: (value){
                ref.read(favouriteProvider.notifier).search(value);
              },
              decoration: InputDecoration(
                hintText: "search",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12)
                )
              ),
            ),
            SizedBox(height: 10,),
            Expanded(
              child: favouriteList.filteredItems.isEmpty ? Center(child: Text("data not found"),) : ListView.builder(
                itemCount: favouriteList.filteredItems.length,
                itemBuilder: (context, index) {
                  final item = favouriteList.filteredItems[index];
                  return ListTile(
                    title: Text(item.name),
                    trailing: Icon(item.favourite ? Icons.favorite : Icons.favorite_outline),
                  );
              },),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        ref.read(favouriteProvider.notifier).addItem();
      }, child: Icon(Icons.add),),
    );
  }
}
