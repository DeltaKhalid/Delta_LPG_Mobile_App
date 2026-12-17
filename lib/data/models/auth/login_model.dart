class LoginModel {
  String? status;
  String? token;
  LoginData? data;

  LoginModel({this.status, this.token, this.data});

  LoginModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    token = json['token'];
    data = json['data'] != null ? LoginData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'token': token,
    if (data != null) 'data': data!.toJson(),
  };
}

class LoginData {
  int? id;
  String? username;
  String? email;
  String? token;
  String? firstName;
  String? lastName;
  bool? isActive;
  String? access;
  String? userType;
  String? xwh;
  String? image;

  LoginData({
    this.id, this.username, this.email, this.token,
    this.firstName, this.lastName, this.isActive,
    this.access, this.userType, this.xwh, this.image,
  });

  LoginData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    email = json['email'];
    token = json['token'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    isActive = json['is_active'];
    access = json['access'];
    userType = json['user_type'];
    xwh = json['xwh'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'email': email,
    'token': token,
    'first_name': firstName,
    'last_name': lastName,
    'is_active': isActive,
    'access': access,
    'user_type': userType,
    'xwh': xwh,
    'image': image,
  };
}
