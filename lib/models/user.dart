class User {
  String name;
  String email;
  String password;
  int? id;
  String? image;

  User({
    required this.name,
    required this.email,
    required this.password,
    this.image,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    name: json["name"],
    email: json["email"],
    image: json['image'],
    password: json['password'],
  );

  Map<String, dynamic> toJson() => {
    "name": this.name,
    "email": this.email,
    'password': this.password,
    'image': this.image,
  };
}
