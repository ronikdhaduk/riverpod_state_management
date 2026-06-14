class FavouriteItem {
  final int id;
  final String name;
  final bool favourite;

  FavouriteItem({required this.id, required this.name, required this.favourite});

  FavouriteItem copyWith({int? id, String? name, bool? favourite}) {
    return FavouriteItem(
        id: id ?? this.id,
        name: name ?? this.name,
        favourite: favourite ?? this.favourite,
    );
  }
}
