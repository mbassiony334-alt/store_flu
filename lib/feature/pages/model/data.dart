// To parse this JSON data, do
//
//     final productLab = productLabFromJson(jsonString);

import 'dart:convert';

ProductLab productLabFromJson(String str) => ProductLab.fromJson(json.decode(str));

String productLabToJson(ProductLab data) => json.encode(data.toJson());

class ProductLab {
    String status;
    String message;
    List<Product> product;

    ProductLab({
        required this.status,
        required this.message,
        required this.product,
    });

    factory ProductLab.fromJson(Map<String, dynamic> json) => ProductLab(
        status: json["status"],
        message: json["message"],
        product: List<Product>.from(json["product"].map((x) => Product.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "product": List<dynamic>.from(product.map((x) => x.toJson())),
    };
}

class Product {
    String id;
    Status status;
    Category category;
    String name;
    double price;
    String description;
    String image;
    List<String> images;
    String company;
    int countInStock;
    int v;
    int sales;

    Product({
        required this.id,
        required this.status,
        required this.category,
        required this.name,
        required this.price,
        required this.description,
        required this.image,
        required this.images,
        required this.company,
        required this.countInStock,
        required this.v,
        required this.sales,
    });

    factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["_id"],
        status: statusValues.map[json["status"]]!,
        category: categoryValues.map[json["category"]]!,
        name: json["name"],
        price: json["price"]?.toDouble(),
        description: json["description"],
        image: json["image"],
        images: List<String>.from(json["images"].map((x) => x)),
        company: json["company"],
        countInStock: json["countInStock"],
        v: json["__v"],
        sales: json["sales"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "status": statusValues.reverse[status],
        "category": categoryValues.reverse[category],
        "name": name,
        "price": price,
        "description": description,
        "image": image,
        "images": List<dynamic>.from(images.map((x) => x)),
        "company": company,
        "countInStock": countInStock,
        "__v": v,
        "sales": sales,
    };
}

enum Category {
    LAPTOPS
}

final categoryValues = EnumValues({
    "Laptops": Category.LAPTOPS
});

enum Status {
    NEW,
    USED
}

final statusValues = EnumValues({
    "New": Status.NEW,
    "Used": Status.USED
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
