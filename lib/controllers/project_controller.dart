import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/portfolio_data.dart';
import '../models/project_model.dart';
import '../theme/app_colors.dart';

/// Manages the project list. Hardcoded seed projects render INSTANTLY
/// (no network wait), then Firestore's `projects` collection streams in
/// live on top of them — any project you add/edit via Admin appears as
/// soon as it syncs, without ever blocking the first paint.
class ProjectController extends GetxController {
  final _db = FirebaseFirestore.instance;
  StreamSubscription? _sub;

  final RxList<ProjectModel> projects = <ProjectModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Show hardcoded projects immediately — zero wait.
    projects.assignAll(seedProjects());
    _listen();
  }

  void _listen() {
    _sub = _db.collection('projects').snapshots().listen((snapshot) {
      final firestoreList = snapshot.docs.map((doc) {
        final data = Map<String, dynamic>.from(doc.data());
        data['id'] = doc.id;
        return ProjectModel.fromJson(data);
      }).toList();

      final firestoreIds = firestoreList.map((p) => p.id).toSet();
      final hardcoded =
          seedProjects().where((p) => !firestoreIds.contains(p.id));

      projects.assignAll([...hardcoded, ...firestoreList]);
    }, onError: (_) {
      // Firestore unreachable — hardcoded projects already showing, so
      // nothing breaks; just no live updates until connection returns.
    });
  }

  ProjectModel? byId(String id) {
    final match = projects.where((p) => p.id == id);
    return match.isEmpty ? null : match.first;
  }

  Future<void> addProject(ProjectModel project) async {
    try {
      final docRef = _db.collection('projects').doc();
      final withId = project.copyWith(id: docRef.id);
      await docRef.set(withId.toJson());
    } catch (e) {
      Get.snackbar('Save failed', e.toString(),
          backgroundColor: AppColors.bgCard, colorText: Colors.redAccent);
      rethrow;
    }
  }

  Future<void> updateProject(ProjectModel project) async {
    try {
      await _db.collection('projects').doc(project.id).update(project.toJson());
    } catch (e) {
      Get.snackbar('Update failed', e.toString(),
          backgroundColor: AppColors.bgCard, colorText: Colors.redAccent);
      rethrow;
    }
  }

  Future<void> deleteProject(String id) async {
    try {
      await _db.collection('projects').doc(id).delete();
    } catch (e) {
      Get.snackbar('Delete failed', e.toString(),
          backgroundColor: AppColors.bgCard, colorText: Colors.redAccent);
      rethrow;
    }
  }

  Future<void> importSeedProjects() async {
    for (final p in seedProjects()) {
      await addProject(p);
    }
  }
}
