// To parse this JSON data, do
//
//     final updateProduct = updateProductFromJson(jsonString);

import 'dart:convert';

UpdateProduct updateProductFromJson(String str) => UpdateProduct.fromJson(json.decode(str));

String updateProductToJson(UpdateProduct data) => json.encode(data.toJson());

class UpdateProduct {
    int? id;
    String? title;
    int? price;
    double? discountPercentage;
    int? stock;
    double? rating;
    List<String>? images;
    String? thumbnail;
    String? description;
    String? brand;
    String? category;

    UpdateProduct({
        this.id,
        this.title,
        this.price,
        this.discountPercentage,
        this.stock,
        this.rating,
        this.images,
        this.thumbnail,
        this.description,
        this.brand,
        this.category,
    });

    factory UpdateProduct.fromJson(Map<String, dynamic> json) => UpdateProduct(
        id: json["id"],
        title: json["title"],
        price: json["price"],
        discountPercentage: json["discountPercentage"]?.toDouble(),
        stock: json["stock"],
        rating: json["rating"]?.toDouble(),
        images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
        thumbnail: json["thumbnail"],
        description: json["description"],
        brand: json["brand"],
        category: json["category"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "price": price,
        "discountPercentage": discountPercentage,
        "stock": stock,
        "rating": rating,
        "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
        "thumbnail": thumbnail,
        "description": description,
        "brand": brand,
        "category": category,
    };
}
