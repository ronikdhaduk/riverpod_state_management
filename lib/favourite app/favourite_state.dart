import 'package:riverpod_state_management/favourite%20app/favourite_item_model_class.dart';

class FavouriteState {
  final List<FavouriteItem> allItems;
  final List<FavouriteItem> filteredItems;
  final String search;

  FavouriteState({required this.allItems, required this.filteredItems, required this.search});

  FavouriteState copyWith({List<FavouriteItem>? allItems, List<FavouriteItem>? filteredItems, String? search}){
    return FavouriteState(
      allItems: allItems ?? this.allItems,
      filteredItems: filteredItems ?? this.filteredItems,
      search: search ?? this.search
    );
  }

}