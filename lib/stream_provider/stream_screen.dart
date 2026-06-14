import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management/stream_provider/stream_provider.dart';

class StreamScreen extends ConsumerWidget {
  const StreamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    log("StreamScreen build...");
    return Scaffold(
      appBar: AppBar(
        title: Text("Stream Provider"),
      ),
      body: Consumer(builder: (context, ref, child) {
        final provider = ref.watch(stockPriceProvider);
        return Center(
          child: provider.when(
            skipLoadingOnRefresh: false,
              data: (data) => Text("$data"),
              error: (error, stackTrace) => TextButton(onPressed: (){
                ref.invalidate(stockPriceProvider);
              }, child: Text("Error: $error")),
              loading: () => CircularProgressIndicator()
          ),
        );
      },),
    );
  }
}
