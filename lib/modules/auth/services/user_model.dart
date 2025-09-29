class UserModel {
  final int? id;
  final String? name;
  final String? password;
  final String? token;
  final String? message;

  UserModel({
    this.id,
    this.name,
    this.password,
    this.token,
    this.message,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['user'] != null ? json['user']['id'] as int? : null,
      name: json['user'] != null ? json['user']['name'] as String? : null,
      // password: null, // password should not be returned by API
      token: json['token'] as String?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "password": password,
      "token": token,
      "message": message,
    };
  }
}
