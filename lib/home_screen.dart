import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management/favourite%20app/favourite_screen.dart';
import 'package:riverpod_state_management/future_provider/future_screen.dart';
import 'package:riverpod_state_management/get_api/post_screen.dart';
import 'package:riverpod_state_management/item_screen.dart';
import 'package:riverpod_state_management/search_screen.dart';
import 'package:riverpod_state_management/slider_provider.dart';
import 'package:riverpod_state_management/stream_provider/stream_screen.dart';

import 'awesome_snackbar.dart';


final counter = StateProvider<int>((ref){
  return 0;
});

final switchVal = StateProvider<bool>((ref){
  return false;
});



class HomeScreen extends ConsumerWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    log("build...");
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Consumer(builder: (context, ref, child) {
                log("build eye");
                final showPassword = ref.watch(sliderPro.select((state)=> state.showPassword));
                return TextFormField(
                  obscureText: showPassword,
                  decoration: InputDecoration(
                    suffixIcon: IconButton(onPressed: (){
                      final stateProvider = ref.read(sliderPro.notifier);
                      stateProvider.state = stateProvider.state.copyWith(showPassword: !showPassword);
                    }, icon: showPassword ? Icon(Icons.visibility_off) : Icon(Icons.visibility))
                  ),
                );
              },),

              SizedBox(height: 20,),

              Consumer(builder: (context, ref, child) {
                log("build slider1");
                final slider = ref.watch(sliderPro.select((state)=> state.slider));
                return Container(
                  height: 200,
                  width: 200,
                  color: Colors.red.withOpacity(slider),
                );
              },),

              Consumer(builder: (context, ref, child) {
                final slider = ref.watch(sliderPro.select((state)=> state.slider));
                return Slider(value: slider, onChanged: (value){
                  final stateProvider = ref.read(sliderPro.notifier);
                  stateProvider.state = stateProvider.state.copyWith(slider: value);
                });
              },),



              Consumer(builder: (context, ref, child) {
                final count = ref.watch(counter);
                log("build2...");
                return Center(
                  child: Text(count.toString(), style: TextStyle(fontSize: 25),),
                );
              },),

              SizedBox(height: 10,),

              Consumer(builder: (context, ref, child) {
                final switchV = ref.watch(switchVal);
                log("build3...");
                return Switch(value: switchV, onChanged: (value){
                  ref.read(switchVal.notifier).state = value;
                });
              },),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: (){
                    ref.read(counter.notifier).state--;
                  }, child: Text("-")),
                  SizedBox(width: 10,),
                  ElevatedButton(onPressed: (){
                    ref.read(counter.notifier).state++;
                  }, child: Text("+")),
                ],
              ),

              Row(
                children: [
                  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SearchScreen()));
                  }, child: Text("Search Screen")),
                  SizedBox(width: 10,),
                  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ItemScreen()));
                  }, child: Text("Item Screen")),
                ],
              ),

              SizedBox(height: 10,),

              Row(
                children: [
                  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => FavouriteScreen()));
                  }, child: Text("Favourite Screen")),
                  SizedBox(width: 10,),
                  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => FutureScreen()));
                  }, child: Text("Future Screen")),
                ],
              ),

              SizedBox(height: 10,),

              Row(
                children: [
                  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => StreamScreen()));
                  }, child: Text("Stream Screen")),
                  SizedBox(width: 10,),
                  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => PostScreen()));
                  }, child: Text("Post Screen Get Api")),
                ],
              ),

              SizedBox(height: 10,),

              Row(
                children: [
                  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => AweseomSnackBarExample()));
                  }, child: Text("Awesome snackbar content")),
                  SizedBox(width: 10,),
                ],
              ),





            ],
          ),
        ),
      ),
    );
  }

}




