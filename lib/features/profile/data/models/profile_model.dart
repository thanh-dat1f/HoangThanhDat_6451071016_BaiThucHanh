class ProfileInfoModel {
  final int id;
  final String name;
  final String email;
  final String location;
  final String aboutMe;
  final String followers;
  final String following;
  final String avatarUrl;

  const ProfileInfoModel({
    required this.id,
    required this.name,
    required this.email,
    required this.location,
    required this.aboutMe,
    required this.followers,
    required this.following,
    required this.avatarUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'location': location,
      'about_me': aboutMe,
      'followers': followers,
      'following': following,
      'avatar_url': avatarUrl,
    };
  }

  factory ProfileInfoModel.fromMap(Map<String, dynamic> map) {
    return ProfileInfoModel(
      id: map['id'] ?? 1,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      location: map['location'] ?? '',
      aboutMe: map['about_me'] ?? '',
      followers: map['followers'] ?? '0',
      following: map['following'] ?? '0',
      avatarUrl: map['avatar_url'] ?? '',
    );
  }

  ProfileInfoModel copyWith({
    int? id,
    String? name,
    String? email,
    String? location,
    String? aboutMe,
    String? followers,
    String? following,
    String? avatarUrl,
  }) {
    return ProfileInfoModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      location: location ?? this.location,
      aboutMe: aboutMe ?? this.aboutMe,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}

class WorkExperienceModel {
  final int? id;
  final String title;
  final String company;
  final String duration;

  const WorkExperienceModel({
    this.id,
    required this.title,
    required this.company,
    required this.duration,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'title': title,
      'company': company,
      'duration': duration,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory WorkExperienceModel.fromMap(Map<String, dynamic> map) {
    return WorkExperienceModel(
      id: map['id'],
      title: map['title'] ?? '',
      company: map['company'] ?? '',
      duration: map['duration'] ?? '',
    );
  }
}

class EducationModel {
  final int? id;
  final String major;
  final String institution;
  final String duration;

  const EducationModel({
    this.id,
    required this.major,
    required this.institution,
    required this.duration,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'major': major,
      'institution': institution,
      'duration': duration,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory EducationModel.fromMap(Map<String, dynamic> map) {
    return EducationModel(
      id: map['id'],
      major: map['major'] ?? '',
      institution: map['institution'] ?? '',
      duration: map['duration'] ?? '',
    );
  }
}

class SkillModel {
  final int? id;
  final String name;

  const SkillModel({
    this.id,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory SkillModel.fromMap(Map<String, dynamic> map) {
    return SkillModel(
      id: map['id'],
      name: map['name'] ?? '',
    );
  }
}

class LanguageModel {
  final int? id;
  final String name;

  const LanguageModel({
    this.id,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory LanguageModel.fromMap(Map<String, dynamic> map) {
    return LanguageModel(
      id: map['id'],
      name: map['name'] ?? '',
    );
  }
}

class AppreciationModel {
  final int? id;
  final String title;
  final String award;
  final String year;

  const AppreciationModel({
    this.id,
    required this.title,
    required this.award,
    required this.year,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'title': title,
      'award': award,
      'year': year,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory AppreciationModel.fromMap(Map<String, dynamic> map) {
    return AppreciationModel(
      id: map['id'],
      title: map['title'] ?? '',
      award: map['award'] ?? '',
      year: map['year'] ?? '',
    );
  }
}
