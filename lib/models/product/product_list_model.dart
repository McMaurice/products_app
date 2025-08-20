import 'dart:convert';

import 'package:products_app/models/product/product_model.dart';

class ProductListModel {
  List<ProductModel> products;
  int total;
  int skip;
  int limit;

  ProductListModel({
    required this.products,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory ProductListModel.fromRawJson(String str) =>
      ProductListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductListModel.fromJson(Map<String, dynamic> json) =>
      ProductListModel(
        products: List<ProductModel>.from(
          json["products"].map((x) => ProductModel.fromJson(x)),
        ),
        total: json["total"],
        skip: json["skip"],
        limit: json["limit"],
      );

  Map<String, dynamic> toJson() => {
    "products": List<dynamic>.from(products.map((x) => x.toJson())),
    "total": total,
    "skip": skip,
    "limit": limit,
  };
}


// JSON example for ProductListModel                          

/*
{
  "products": [
    {
      "id": 1,
      "title": "iPhone 9",
      "description": "An apple mobile which is nothing like apple",
      "category": "smartphones",
      "price": 549,
      "discountPercentage": 12.96,
      "rating": 4.69,
      "stock": 94,
      "brand": "Apple",
      "thumbnail": "https://dummyjson.com/image/iPhone-9.jpg",
      "images": [
        "https://dummyjson.com/image/iPhone-9-1.jpg",
        "https://dummyjson.com/image/iPhone-9-2.jpg"
      ]
    }
  ],
  "total": 100,
  "skip": 0,
  "limit": 10
}
*/