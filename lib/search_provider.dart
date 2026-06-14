
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchProvider = StateNotifierProvider<SearchNotifier, SearchState>((ref){
  return SearchNotifier();
});


class SearchNotifier extends StateNotifier<SearchState> {
  SearchNotifier() : super(SearchState(search: "",showPassword: false));

  void search(String query){
    state = state.copyWith(search: query);
  }

  void setShowPassword(bool? value){
    state = state.copyWith(showPassword: value);
  }
}

class SearchState{
  final String search;
  final bool showPassword;

  SearchState({required this.search, required this.showPassword});

  SearchState copyWith({String? search, bool? showPassword}) {
    return SearchState(
        search: search ?? this.search,
      showPassword: showPassword ?? this.showPassword,
    );
  }


}