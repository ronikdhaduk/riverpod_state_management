import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management/search_provider.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer(builder: (context, ref, child) {
            final showPassword = ref.watch(searchProvider.select((state)=> state.showPassword));
            return TextField(
              obscureText: showPassword,
              decoration: InputDecoration(
                  suffixIcon: IconButton(onPressed: (){
                    ref.read(searchProvider.notifier).setShowPassword(!showPassword);
                  }, icon: showPassword ? Icon(Icons.visibility_off) : Icon(Icons.visibility))
              ),
              onChanged: (value){
                ref.read(searchProvider.notifier).search(value);
              },
            );
          },),

          SizedBox(height: 20,),
          Consumer(builder: (context, ref, child) {
            final search = ref.watch(searchProvider.select((state)=> state.search));
            return Text(search);
          },)
        ],
      ),
    );
  }
}