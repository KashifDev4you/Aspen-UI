// To parse this JSON data, do
//
//     final userWithParameter = userWithParameterFromJson(jsonString);

import 'dart:convert';

UserWithParameter userWithParameterFromJson(String str) => UserWithParameter.fromJson(json.decode(str));

String userWithParameterToJson(UserWithParameter data) => json.encode(data.toJson());

class UserWithParameter {
    List<dynamic>? users;
    int? total;
    int? skip;
    int? limit;

    UserWithParameter({
        this.users,
        this.total,
        this.skip,
        this.limit,
    });

    factory UserWithParameter.fromJson(Map<String, dynamic> json) => UserWithParameter(
        users: json["users"] == null ? [] : List<dynamic>.from(json["users"]!.map((x) => x)),
        total: json["total"],
        skip: json["skip"],
        limit: json["limit"],
    );

    Map<String, dynamic> toJson() => {
        "users": users == null ? [] : List<dynamic>.from(users!.map((x) => x)),
        "total": total,
        "skip": skip,
        "limit": limit,
    };
}
