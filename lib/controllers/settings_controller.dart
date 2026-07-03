import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../models/contact_settings_model.dart';
import '../models/profile_model.dart';

/// Loads / updates the editable contact info (phone, email, linkedin)
/// from Firestore: settings/contact. Falls back to defaultProfile values
/// until Firestore has a doc (i.e. before the admin saves it once).
class SettingsController extends GetxController {
  final _db = FirebaseFirestore.instance;
  StreamSubscription? _sub;

  final Rx<ContactSettingsModel> contact = ContactSettingsModel(
    phone: defaultProfile.phone,
    email: defaultProfile.email,
    linkedin: defaultProfile.linkedin,
  ).obs;

  @override
  void onInit() {
    super.onInit();
    _sub = _db.collection('settings').doc('contact').snapshots().listen((doc) {
      if (doc.exists && doc.data() != null) {
        contact.value = ContactSettingsModel.fromJson(doc.data()!);
      }
    });
  }

  Future<void> updateContact(ContactSettingsModel updated) async {
    await _db.collection('settings').doc('contact').set(updated.toJson());
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}
