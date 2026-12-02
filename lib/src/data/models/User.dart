import 'package:flutter_app_uber/src/data/models/Role.dart';

class User {
    int? id;
    String name;
    String lastname;
    String email;
    String phone;
    String? password;
    String? image;
    String? notificationToken;
    DateTime? createdAt;
    DateTime? updatedAt;
    List<Role>? roles;

    User({
        this.id,
        required this.name,
        required this.lastname,
        required this.email,
        required this.phone,
        this.password,
        this.image,
        this.notificationToken,
        this.createdAt,
        this.updatedAt,
        this.roles,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        lastname: json["lastname"],
        email: json["email"],
        phone: json["phone"],
        image: json["image"],
        notificationToken: json["notification_token"],
        roles: json["roles"] !=null 
        ? List<Role>.from(json["roles"].map((x) => Role.fromJson(x)))
        : [],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "lastname": lastname,
        "email": email,
        "phone": phone,
        "image": image,
        "notification_token": notificationToken,
        "password": password,
        "roles": roles != null 
        ? List<dynamic>.from(roles!.map((x) => x.toJson()))
        : [],
    };
}