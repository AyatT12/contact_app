class ContactModel {
  final String name;
  final String email;
  final String phone;
  final String imagePath;

  ContactModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.imagePath,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'imagePath': imagePath,
    };
  }

  factory ContactModel.fromJson(Map<String, dynamic> json) {
    return ContactModel(
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      imagePath: json['imagePath'],
    );
  }
}
