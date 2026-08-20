// To parse this JSON data, do
//
//     final productCategories = productCategoriesFromJson(jsonString);

import 'dart:convert';

List<ProductCategories> productCategoriesFromJson(String str) => List<ProductCategories>.from(json.decode(str).map((x) => ProductCategories.fromJson(x)));

String productCategoriesToJson(List<ProductCategories> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProductCategories {
    String? slug;
    String? name;
    String? url;

    ProductCategories({
        this.slug,
        this.name,
        this.url,
    });

    factory ProductCategories.fromJson(Map<String, dynamic> json) => ProductCategories(
        slug: json["slug"],
        name: json["name"],
        url: json["url"],
    );

    Map<String, dynamic> toJson() => {
        "slug": slug,
        "name": name,
        "url": url,
    };
}
