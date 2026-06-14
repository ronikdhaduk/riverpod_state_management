
import 'package:flutter_riverpod/flutter_riverpod.dart';

final futureProvider = FutureProvider<List<String>>((ref)async{
  await Future.delayed(Duration(seconds: 2));
  return ["list 1", "list 2", "list 3"];
});