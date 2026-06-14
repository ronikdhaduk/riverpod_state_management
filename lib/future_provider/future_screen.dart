import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management/future_provider/future_provider.dart';

class FutureScreen extends ConsumerWidget {
  const FutureScreen({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(futureProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Future Provider"),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        ref.invalidate(futureProvider);
      }, child: Icon(Icons.refresh),),
      body: Center(
        child: provider.when(
          skipLoadingOnRefresh: false,
            data: (data) => ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
           return Text(data[index]);
            },),
            error: (error, stackTrace) => Text("$error"),
            loading: ()=> CircularProgressIndicator()
        ),
      ),
    );
  }
}
