class UserModel {

  final String name;
  final String profileImageUrl;

  UserModel({
    required this.name,
    required this.profileImageUrl,
  });

  // Convert User object to JSON
  Map<String, dynamic> toJson() {
    return {
  
      'name': name,
      
      'profileImageUrl': profileImageUrl,
    };
  }

  // Create User object from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(

      name: json['name'] ?? '',

      profileImageUrl: json['profileImageUrl'] ?? '',
    );
  }
}