class ContactSettingsModel {
  final String phone;
  final String email;
  final String linkedin;
  final String photoUrl;
  final String githubUrl;

  const ContactSettingsModel({
    required this.phone,
    required this.email,
    required this.linkedin,
    this.photoUrl = '',
    this.githubUrl = '',
  });

  Map<String, dynamic> toJson() => {
        'phone': phone,
        'email': email,
        'linkedin': linkedin,
        'photoUrl': photoUrl,
        'githubUrl': githubUrl,
      };

  factory ContactSettingsModel.fromJson(Map<String, dynamic> json) =>
      ContactSettingsModel(
        phone: json['phone'] ?? '',
        email: json['email'] ?? '',
        linkedin: json['linkedin'] ?? '',
        photoUrl: json['photoUrl'] ?? '',
        githubUrl: json['githubUrl'] ?? '',
      );
}
