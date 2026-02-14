class CartModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String image;
  final double rating;
  final int quantity;
  final bool isSelected;

  CartModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
    required this.rating,
    required this.quantity,
    this.isSelected = false,
  });

  CartModel copyWith({
    int? id,
    String? title,
    String? description,
    double? price,
    String? category,
    String? image,
    double? rating,
    int? quantity,
    bool? isSelected,
  }) {
    return CartModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      image: image ?? this.image,
      rating: rating ?? this.rating,
      quantity: quantity ?? this.quantity,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
