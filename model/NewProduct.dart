// To parse this JSON data, do
//
//     final newProduct = newProductFromJson(jsonString);

import 'dart:convert';

NewProduct newProductFromJson(String str) => NewProduct.fromJson(json.decode(str));

String newProductToJson(NewProduct data) => json.encode(data.toJson());

class NewProduct {
    int? id;
    String? title;
    int? price;
    double? discountPercentage;
    int? stock;
    double? rating;
    String? thumbnail;
    String? description;
    String? brand;
    String? category;

    NewProduct({
        this.id,
        this.title,
        this.price,
        this.discountPercentage,
        this.stock,
        this.rating,
        this.thumbnail,
        this.description,
        this.brand,
        this.category,
    });

    factory NewProduct.fromJson(Map<String, dynamic> json) => NewProduct(
        id: json["id"],
        title: json["title"],
        price: json["price"],
        discountPercentage: json["discountPercentage"]?.toDouble(),
        stock: json["stock"],
        rating: json["rating"]?.toDouble(),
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
        "thumbnail": thumbnail,
        "description": description,
        "brand": brand,
        "category": category,
    };
}
