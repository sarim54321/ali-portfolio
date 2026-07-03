import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum ProjectStatus { live, inProgress, concept }

extension ProjectStatusX on ProjectStatus {
  String get label {
    switch (this) {
      case ProjectStatus.live:
        return 'PRODUCTION · LIVE';
      case ProjectStatus.inProgress:
        return 'IN DEVELOPMENT';
      case ProjectStatus.concept:
        return 'CONCEPT';
    }
  }

  Color get color {
    switch (this) {
      case ProjectStatus.live:
        return AppColors.live;
      case ProjectStatus.inProgress:
        return AppColors.inProgress;
      case ProjectStatus.concept:
        return AppColors.concept;
    }
  }

  static ProjectStatus fromString(String value) {
    return ProjectStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ProjectStatus.live,
    );
  }
}

/// One screenshot/image entry with an optional caption.
class ProjectImage {
  final String assetPath;
  final String label;

  ProjectImage({required this.assetPath, this.label = ''});

  Map<String, dynamic> toJson() => {'assetPath': assetPath, 'label': label};

  factory ProjectImage.fromJson(Map<String, dynamic> json) => ProjectImage(
        assetPath: json['assetPath'] ?? '',
        label: json['label'] ?? '',
      );
}

class ProjectModel {
  final String id;
  final String name; // e.g. "Accurate Education System"
  final String title; // e.g. "Learning Management System (LMS)"
  final String shortDescription; // one-liner for cards
  final String fullDescription; // longer paragraph for detail page
  final List<String> techStack;
  final String backend;
  final String workType; // e.g. "Freelance · Solo Developer"
  final String category; // e.g. "Mobile App", "Web + Mobile App"
  final String completionTime; // e.g. "8 weeks"
  final String year;
  final ProjectStatus status;
  final String futurePlans;
  final List<String> keyFeatures;
  final List<ProjectImage> images;
  final String liveUrl;
  final String sourceUrl;
  final String version; // e.g. "v1.0.0"

  ProjectModel({
    required this.id,
    required this.name,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.techStack,
    required this.backend,
    required this.workType,
    required this.category,
    required this.completionTime,
    required this.year,
    required this.status,
    required this.futurePlans,
    required this.keyFeatures,
    required this.images,
    this.liveUrl = '',
    this.sourceUrl = '',
    this.version = 'v1.0.0',
  });

  ProjectModel copyWith({
    String? id,
    String? name,
    String? title,
    String? shortDescription,
    String? fullDescription,
    List<String>? techStack,
    String? backend,
    String? workType,
    String? category,
    String? completionTime,
    String? year,
    ProjectStatus? status,
    String? futurePlans,
    List<String>? keyFeatures,
    List<ProjectImage>? images,
    String? liveUrl,
    String? sourceUrl,
    String? version,
  }) {
    return ProjectModel(
      id: id ?? this.id,
      name: name ?? this.name,
      title: title ?? this.title,
      shortDescription: shortDescription ?? this.shortDescription,
      fullDescription: fullDescription ?? this.fullDescription,
      techStack: techStack ?? this.techStack,
      backend: backend ?? this.backend,
      workType: workType ?? this.workType,
      category: category ?? this.category,
      completionTime: completionTime ?? this.completionTime,
      year: year ?? this.year,
      status: status ?? this.status,
      futurePlans: futurePlans ?? this.futurePlans,
      keyFeatures: keyFeatures ?? this.keyFeatures,
      images: images ?? this.images,
      liveUrl: liveUrl ?? this.liveUrl,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      version: version ?? this.version,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'title': title,
        'shortDescription': shortDescription,
        'fullDescription': fullDescription,
        'techStack': techStack,
        'backend': backend,
        'workType': workType,
        'category': category,
        'completionTime': completionTime,
        'year': year,
        'status': status.name,
        'futurePlans': futurePlans,
        'keyFeatures': keyFeatures,
        'images': images.map((e) => e.toJson()).toList(),
        'liveUrl': liveUrl,
        'sourceUrl': sourceUrl,
        'version': version,
      };

  factory ProjectModel.fromJson(Map<String, dynamic> json) => ProjectModel(
        id: json['id'],
        name: json['name'] ?? '',
        title: json['title'] ?? '',
        shortDescription: json['shortDescription'] ?? '',
        fullDescription: json['fullDescription'] ?? '',
        techStack: List<String>.from(json['techStack'] ?? []),
        backend: json['backend'] ?? '',
        workType: json['workType'] ?? '',
        category: json['category'] ?? '',
        completionTime: json['completionTime'] ?? '',
        year: json['year'] ?? '',
        status: ProjectStatusX.fromString(json['status'] ?? 'live'),
        futurePlans: json['futurePlans'] ?? '',
        keyFeatures: List<String>.from(json['keyFeatures'] ?? []),
        images: (json['images'] as List<dynamic>? ?? [])
            .map((e) => ProjectImage.fromJson(e))
            .toList(),
        liveUrl: json['liveUrl'] ?? '',
        sourceUrl: json['sourceUrl'] ?? '',
        version: json['version'] ?? 'v1.0.0',
      );
}
