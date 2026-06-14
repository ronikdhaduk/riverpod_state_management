import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management/favourite%20app/favourite_item_model_class.dart';
import 'package:riverpod_state_management/favourite%20app/favourite_state.dart';

final favouriteProvider = StateNotifierProvider<FavouriteNotifier, FavouriteState>((ref){
  return FavouriteNotifier();
});

class FavouriteNotifier extends StateNotifier<FavouriteState>{
  FavouriteNotifier() : super(FavouriteState(allItems: [], filteredItems: [], search: ""));

  void addItem(){
    List<FavouriteItem> item = [
      FavouriteItem(id: 1, name: "MacBook", favourite: true),
      FavouriteItem(id: 2, name: "iPhone", favourite: false),
      FavouriteItem(id: 3, name: "G-force 3060", favourite: false),
      FavouriteItem(id: 4, name: "Samsung Ultra", favourite: true),
      FavouriteItem(id: 5, name: "Google Pixel 9", favourite: false),
      FavouriteItem(id: 6, name: "iPad Pro 13", favourite: true),
    ];
    state = state.copyWith(allItems: item.toList(), filteredItems: item.toList());
  }

  void search(String search){
    state = state.copyWith(filteredItems: _filterItem(state.allItems, search));
  }

  List<FavouriteItem> _filterItem(List<FavouriteItem> items, String search){
    if(search.isEmpty){
      return items;
    }
    return items.where((item)=> item.name.toLowerCase().contains(search.toLowerCase())).toList();
  }

  void favourite(String option){
    state = state.copyWith(filteredItems: _favouriteItem(state.allItems, option));
  }

  List<FavouriteItem> _favouriteItem(List<FavouriteItem> items, String option){
    if(option == "All"){
      return items;
    }
    return items.where((item)=> item.favourite == true ).toList();
  }



}