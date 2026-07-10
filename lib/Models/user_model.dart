class UserModel {
  final int? id;
  final String? name;
  final String? email;
  final String? city;
  final String? companyName;
  final String? department;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.city,
    this.companyName,
    this.department,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      // The API nests city inside 'address' and company inside 'company'
      city: json['address']?['city'],
      companyName: json['company']?['name'],
      department: json['company']?['catchPhrase'], // Using catchphrase as a placeholder for department
    );
  }
}