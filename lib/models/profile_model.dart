/// Static-ish profile/CV data. Exposed through ProfileController so it can
/// later be made editable the same way projects are.
class ProfileModel {
  final String name;
  final String title;
  final String bio;
  final String phone;
  final String email;
  final String linkedin;
  final String location;
  final String education;
  final String currentRole;
  final String currentCompany;
  final Map<String, List<String>> skillGroups;

  const ProfileModel({
    required this.name,
    required this.title,
    required this.bio,
    required this.phone,
    required this.email,
    required this.linkedin,
    required this.location,
    required this.education,
    required this.currentRole,
    required this.currentCompany,
    required this.skillGroups,
  });
}

final defaultProfile = ProfileModel(
  name: 'Ali Ahmed',
  title:
      'Flutter & Dart Mobile App Developer | Mobile Applications | Websites | Desktop Applications',
  bio: 'I build production-ready, cross-platform apps with Flutter — from '
      'real-time admin/user systems to AI-powered, on-device experiences. '
      'Comfortable owning a product end to end: UI, state management, '
      'Firebase backends, and shipping to real users.',
  phone: '+92-331-7417432',
  email: 'alikhan7417432@gmail.com',
  linkedin: 'www.linkedin.com/in/ali-flutter-developer',
  location: 'Tarbela Ghazi, Haripur, KPK, Pakistan',
  education: 'B.S. Computer Science — University of Haripur (CGPA 3.5/4.0)',
  currentRole: 'Junior Flutter Developer',
  currentCompany: 'Lexus Code Developers, Ghazi',
  skillGroups: {
    'Mobile Development': ['Flutter', 'Dart', 'Android & iOS (cross-platform)'],
    'Backend & Database': [
      'Firebase',
      'Firestore',
      'Firebase Authentication',
      'REST APIs',
    ],
    'State Management': ['GetX (Observables, Controllers, Routing)'],
    'AI / ML': ['TFLite on-device ML', 'NLP', 'Mood / Emotion Detection'],
    'Tools & IDEs': ['VS Code', 'Android Studio', 'Git', 'GitHub'],
    'Architecture': ['Clean Architecture', 'MVC', 'MVVM'],
  },
);
