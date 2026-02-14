class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String? brand;
  final String category;
  final String thumbnail;
  final List<String> images;
  final List<ReviewModel> reviews;
  final String availabilityStatus;
  final String shippingInformation;
  final String warrantyInformation;
  final String returnPolicy;
  final int minimumOrderQuantity;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    this.brand,
    required this.category,
    required this.thumbnail,
    required this.images,
    required this.reviews,
    this.availabilityStatus = 'In Stock',
    this.shippingInformation = '',
    this.warrantyInformation = '',
    this.returnPolicy = '',
    this.minimumOrderQuantity = 1,
  });

  double get discountedPrice => price - (price * discountPercentage / 100);

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: json['stock'] as int? ?? 0,
      brand: json['brand'] as String?,
      category: json['category'] as String? ?? '',
      thumbnail: json['thumbnail'] as String? ?? '',
      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      reviews:
          (json['reviews'] as List<dynamic>?)
              ?.map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      availabilityStatus: json['availabilityStatus'] as String? ?? 'In Stock',
      shippingInformation: json['shippingInformation'] as String? ?? '',
      warrantyInformation: json['warrantyInformation'] as String? ?? '',
      returnPolicy: json['returnPolicy'] as String? ?? '',
      minimumOrderQuantity: json['minimumOrderQuantity'] as int? ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'discountPercentage': discountPercentage,
      'rating': rating,
      'stock': stock,
      'brand': brand,
      'category': category,
      'thumbnail': thumbnail,
      'images': images,
      'reviews': reviews.map((e) => e.toJson()).toList(),
      'availabilityStatus': availabilityStatus,
      'shippingInformation': shippingInformation,
      'warrantyInformation': warrantyInformation,
      'returnPolicy': returnPolicy,
      'minimumOrderQuantity': minimumOrderQuantity,
    };
  }

  ProductModel copyWith({
    int? id,
    String? title,
    String? description,
    double? price,
    double? discountPercentage,
    double? rating,
    int? stock,
    String? brand,
    String? category,
    String? thumbnail,
    List<String>? images,
    List<ReviewModel>? reviews,
    String? availabilityStatus,
    String? shippingInformation,
    String? warrantyInformation,
    String? returnPolicy,
    int? minimumOrderQuantity,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      rating: rating ?? this.rating,
      stock: stock ?? this.stock,
      brand: brand ?? this.brand,
      category: category ?? this.category,
      thumbnail: thumbnail ?? this.thumbnail,
      images: images ?? this.images,
      reviews: reviews ?? this.reviews,
      availabilityStatus: availabilityStatus ?? this.availabilityStatus,
      shippingInformation: shippingInformation ?? this.shippingInformation,
      warrantyInformation: warrantyInformation ?? this.warrantyInformation,
      returnPolicy: returnPolicy ?? this.returnPolicy,
      minimumOrderQuantity: minimumOrderQuantity ?? this.minimumOrderQuantity,
    );
  }
}

class ReviewModel {
  final int rating;
  final String comment;
  final String reviewerName;
  final String reviewerEmail;
  final DateTime? date;

  ReviewModel({
    required this.rating,
    required this.comment,
    required this.reviewerName,
    required this.reviewerEmail,
    this.date,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      rating: json['rating'] as int? ?? 0,
      comment: json['comment'] as String? ?? '',
      reviewerName: json['reviewerName'] as String? ?? '',
      reviewerEmail: json['reviewerEmail'] as String? ?? '',
      date: json['date'] != null ? DateTime.tryParse(json['date']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rating': rating,
      'comment': comment,
      'reviewerName': reviewerName,
      'reviewerEmail': reviewerEmail,
      'date': date?.toIso8601String(),
    };
  }
}
