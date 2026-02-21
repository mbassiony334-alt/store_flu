// To parse this JSON data, do
//
//     final user = userFromJson(jsonString);

import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class User {
    String ? name;
    String ?email;
    String ?phone;
    String ?nationalId;
    String ?gender;
    String ?profileImage;
    String ?token;

    User({
        this.name,
        this.email,
        this.phone,
        this.nationalId,
        this.gender,
        this.profileImage,
        this.token,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        nationalId: json["nationalId"],
        gender: json["gender"],
        profileImage: json["profileImage"],
        token: json["token"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "email": email,
        "phone": phone,
        "nationalId": nationalId,
        "gender": gender,
        "profileImage": profileImage,
        "token": token,
    };
}
